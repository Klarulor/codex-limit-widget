package ee.klarulor.allowance;

import android.app.PendingIntent;
import android.app.job.JobInfo;
import android.app.job.JobParameters;
import android.app.job.JobScheduler;
import android.os.PersistableBundle;
import android.appwidget.AppWidgetManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.Intent;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.SystemClock;
import android.widget.RemoteViews;
import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

final class Profiles {
    static final String DEFAULT = "default";
    static final String NONE = "none";
    static final String FOLLOW = "follow", CYCLE = "cycle", PIN = "pin:", STACK = "stack", SEGMENTS = "segments";
    static final String ID = AppWidgetManager.EXTRA_APPWIDGET_ID;
    static final String ACTION_NEXT = "ee.klarulor.allowance.PROFILE_NEXT";
    static final String ACTION_REFRESH = "ee.klarulor.allowance.WIDGET_REFRESH";
    private static volatile int nextSlot;

    private Profiles() {}

    private static class Scope extends ContextWrapper {
        final String profile;
        final int widget;
        Scope(Context base, String profile, int widget) {
            super(base);
            this.profile = profile;
            this.widget = widget;
        }
    }

    private static Scope binding(Context c) {
        while (c instanceof ContextWrapper) {
            if (c instanceof Scope) return (Scope)c;
            Context base = ((ContextWrapper)c).getBaseContext();
            if (base == null || base == c) break;
            c = base;
        }
        return null;
    }

    private static Context app(Context c) {
        Context a = c.getApplicationContext();
        return a == null ? c : a;
    }

    private static SharedPreferences registry(Context c) {
        return app(c).getSharedPreferences("codex_profiles_v1", Context.MODE_PRIVATE);
    }

    static String label(Context c, String name) {
        int pkg = 0x7f050023;
        int id = c.getResources().getIdentifier(name, "string", c.getResources().getResourcePackageName(pkg));
        return id == 0 ? name : c.getString(id);
    }

    private static boolean validId(String id) { return id != null && id.matches("[a-f0-9]{32}"); }

    static synchronized LinkedHashMap<String,String> list(Context c) {
        LinkedHashMap<String,String> names = new LinkedHashMap<>();
        SharedPreferences store = registry(c);
        names.put(DEFAULT, store.getString("default_name", ""));
        try {
            JSONArray rows = new JSONArray(store.getString("profiles", "[]"));
            for (int i = 0; i < rows.length(); i++) {
                JSONObject row = rows.optJSONObject(i);
                if (row == null) continue;
                String id = row.optString("id");
                String name = row.optString("name").trim();
                if (validId(id) && name.length() > 0) names.put(id, name);
            }
        } catch (JSONException ignored) {}
        return names;
    }

    static String name(Context c, String id) {
        String n = list(c).get(id);
        if (n == null) return label(c, "profile_none");
        return n.isEmpty() ? label(c, "profile_personal") : n;
    }

    static String active(Context c) {
        String id = registry(c).getString("active", DEFAULT);
        return list(c).containsKey(id) ? id : DEFAULT;
    }

    static String profile(Context c) {
        Scope s = binding(c);
        return s == null ? active(c) : s.profile;
    }

    static Context screen(Context localized) {
        return new Scope(localized, active(localized), 0);
    }

    static Context scopedApp(Context current) {
        return new Scope(app(current), profile(current), 0);
    }

    static boolean allowed(Context c) { return list(c).containsKey(profile(c)); }

    static SharedPreferences sourcePrefs(Context c) {
        String id = profile(c);
        String file = DEFAULT.equals(id) ? "limits" : "codex_source_" + id;
        return app(c).getSharedPreferences(file, Context.MODE_PRIVATE);
    }

    static synchronized void saveSnapshot(Context c, String data) {
        if (allowed(c)) sourcePrefs(c).edit().putString("snapshot", data).commit();
    }

    private static File profileParent(Context c, String id) {
        return new File(new File(app(c).getFilesDir(), "codex-profiles"), id);
    }

    static File codexRoot(Context c) throws IOException {
        String id = profile(c);
        if (DEFAULT.equals(id)) return app(c).getFilesDir(); // beta.14 migration in place
        if (!validId(id) || !allowed(c)) throw new IOException("Unknown Codex profile");
        File p = profileParent(c, id);
        if (!p.isDirectory() && !p.mkdirs() && !p.isDirectory()) {
            throw new IOException("Could not open private Codex folder");
        }
        return p;
    }

    private static void write(Context c, Map<String,String> names) {
        JSONArray rows = new JSONArray();
        for (Map.Entry<String,String> row : names.entrySet()) {
            if (DEFAULT.equals(row.getKey())) continue;
            try {
                rows.put(new JSONObject().put("id", row.getKey()).put("name", row.getValue()));
            } catch (JSONException e) { throw new IllegalStateException(e); }
        }
        registry(c).edit().putString("profiles", rows.toString())
                .putString("default_name", names.get(DEFAULT)).apply();
    }

    static synchronized boolean setActive(Context c, String id) {
        if (!list(c).containsKey(id)) return false;
        registry(c).edit().putString("active", id).apply();
        return true;
    }

    static synchronized String create(Context c, String name) {
        LinkedHashMap<String,String> names = list(c);
        String id = UUID.randomUUID().toString().replace("-", "");
        names.put(id, name);
        write(c, names);
        return id;
    }

    static synchronized boolean rename(Context c, String id, String name) {
        LinkedHashMap<String,String> names = list(c);
        if (!names.containsKey(id)) return false;
        names.put(id, name);
        write(c, names);
        return true;
    }

    private static void erase(File path) throws IOException {
        if (!Files.exists(path.toPath(), LinkOption.NOFOLLOW_LINKS)) return;
        if (Files.isDirectory(path.toPath(), LinkOption.NOFOLLOW_LINKS)) {
            File[] files = path.listFiles();
            if (files == null) throw new IOException("Could not read local profile folder");
            for (File child : files) erase(child);
        }
        Files.deleteIfExists(path.toPath());
    }

    static synchronized boolean remove(Context c, String id) throws IOException {
        if (!validId(id)) return false; // the original profile can instead be signed out
        LinkedHashMap<String,String> names = list(c);
        if (!names.containsKey(id) || !LocalCodex.busy.compareAndSet(false, true)) return false;
        try {
            erase(profileParent(c, id)); // never follows symlinks
            Context source = new Scope(app(c), id, 0);
            if (!sourcePrefs(source).edit().clear().commit()) throw new IOException("Could not clear local profile storage");
            names.remove(id);
            write(c, names);
            SharedPreferences sp = registry(c);
            SharedPreferences.Editor edit = sp.edit();
            if (id.equals(sp.getString("active", DEFAULT))) edit.putString("active", DEFAULT);
            for (int widget : widgetIds(c)) {
                if ((PIN + id).equals(mode(c, widget))) edit.putString("mode_" + widget, NONE);
                if (id.equals(sp.getString("shown_" + widget, ""))) edit.remove("shown_" + widget);
            }
            edit.apply();
            return true;
        } finally { LocalCodex.busy.set(false); }
    }

    static int[] widgetIds(Context c) {
        AppWidgetManager manager = AppWidgetManager.getInstance(c);
        return manager == null ? new int[0] : manager.getAppWidgetIds(new ComponentName(c, Widget.class));
    }

    private static boolean ownsWidget(Context c, int widget) {
        for (int id : widgetIds(c)) if (id == widget) return true;
        return false;
    }

    static String mode(Context c, int widget) {
        return registry(c).getString("mode_" + widget, FOLLOW);
    }

    static synchronized void setMode(Context c, int widget, String mode) {
        if (!ownsWidget(c, widget)) return;
        if (!FOLLOW.equals(mode) && !CYCLE.equals(mode) && !NONE.equals(mode)
                && !(mode.startsWith(PIN) && list(c).containsKey(mode.substring(PIN.length())))) return;
        registry(c).edit().putString("mode_" + widget, mode).remove("shown_" + widget).apply();
    }

    static void removeWidgets(Context c, int[] ids) {
        SharedPreferences.Editor edit = registry(c).edit();
        for (int id : ids) edit.remove("mode_" + id).remove("shown_" + id).remove("compare_" + id);
        edit.apply();
    }

    static String widgetProfile(Context c, int widget) {
        String mode = mode(c, widget);
        Map<String,String> names = list(c);
        if (mode.startsWith(PIN)) {
            String id = mode.substring(PIN.length());
            return names.containsKey(id) ? id : NONE;
        }
        if (NONE.equals(mode)) return NONE;
        if (CYCLE.equals(mode)) {
            String id = registry(c).getString("shown_" + widget, "");
            if (names.containsKey(id)) return id;
        }
        return active(c);
    }

    static boolean comparison(String mode) { return STACK.equals(mode) || SEGMENTS.equals(mode); }

    static int widgetId(Context c) {
        Scope s = binding(c);
        return s == null ? 0 : s.widget;
    }

    static boolean comparisonWidget(Context c) { return comparison(mode(c, widgetId(c))); }

    static synchronized ArrayList<String> comparisonIds(Context c, int widget) {
        ArrayList<String> ids = new ArrayList<>();
        Map<String,String> names = list(c);
        try {
            JSONArray a = new JSONArray(registry(c).getString("compare_" + widget, "[]"));
            for (int i = 0; i < a.length(); i++) {
                String id = a.optString(i);
                if (names.containsKey(id) && !ids.contains(id)) ids.add(id);
            }
        } catch (JSONException ignored) {}
        return ids;
    }

    static synchronized void setComparison(Context c, int widget, String mode, List<String> ids) {
        if (!ownsWidget(c, widget) || !comparison(mode)) return;
        Map<String,String> names = list(c);
        LinkedHashSet<String> chosen = new LinkedHashSet<>();
        for (String id : ids) if (names.containsKey(id)) chosen.add(id);
        if (chosen.isEmpty()) return;
        registry(c).edit().putString("mode_" + widget, mode)
                .putString("compare_" + widget, new JSONArray(chosen).toString()).remove("shown_" + widget).apply();
    }

    static Context forProfile(Context c, String id) {
        return new Scope(app(c), list(c).containsKey(id) ? id : NONE, 0);
    }

    static Context forWidget(Context c, int widget) {
        return new Scope(c, widgetProfile(c, widget), widget);
    }

    static Context forRefresh(Context c, Intent i) {
        int id = i.getIntExtra(ID, 0);
        if (id == 0 && !i.hasExtra(ID)) return scopedApp(c); // pending intent installed by an older release
        return ownsWidget(c, id) ? forWidget(app(c), id) : new Scope(app(c), NONE, 0);
    }

    static synchronized boolean handleCycle(Context c, Intent i) {
        int selected = i.getIntExtra(ID, 0);
        if (ACTION_REFRESH.equals(i.getAction()) && ownsWidget(c, selected)
                && comparison(mode(c, selected))) {
            try {
                PersistableBundle extras = new PersistableBundle();
                extras.putInt("compare_widget", selected);
                JobScheduler scheduler = c.getSystemService(JobScheduler.class);
                if (scheduler != null) scheduler.schedule(new JobInfo.Builder(321, new ComponentName(c, RefreshJob.class))
                        .setOverrideDeadline(0).setExtras(extras).build());
            } catch (RuntimeException ignored) {}
            return true;
        }
        if (!ACTION_NEXT.equals(i.getAction())) return false;
        int widget = i.getIntExtra(ID, 0);
        if (!ownsWidget(c, widget) || !CYCLE.equals(mode(c, widget))) return true;
        ArrayList<String> ids = new ArrayList<>(list(c).keySet());
        int current = ids.indexOf(widgetProfile(c, widget));
        if (!ids.isEmpty()) registry(c).edit().putString("shown_" + widget,
                ids.get((current + 1) % ids.size())).apply();
        Widget.show(c);
        RefreshJob.schedule(c);
        // The normal refresh receiver can now request this specific, validated widget.
        if (RefreshJob.hasSource(forWidget(c, widget))) {
            i.setAction(ACTION_REFRESH);
            return false;
        }
        return true;
    }

    static void decorate(Context c, RemoteViews v, boolean tapToRefresh) {
        Scope scope = binding(c);
        int widget = scope == null ? 0 : scope.widget;
        String m = mode(c, widget);
        String profile = profile(c);
        Context loc = Language.wrap(c);
        String title = name(loc, profile);
        boolean showName = !DEFAULT.equals(profile) || list(c).size() > 1 || !FOLLOW.equals(m);
        if (showName) {
            v.setTextViewText(0x7f03000d, title + (CYCLE.equals(m) ? "  ⇄" : ""));
            v.setTextViewText(0x7f030001, "5h · " + title);
        }
        int flags = PendingIntent.FLAG_IMMUTABLE | PendingIntent.FLAG_UPDATE_CURRENT;
        Intent launch = new Intent(c, Main.class);
        PendingIntent open = PendingIntent.getActivity(c, 0, launch, flags);
        Intent refresh = new Intent(c, Widget.class).setAction(ACTION_REFRESH).putExtra(ID, widget)
                .setData(Uri.parse("codexlimitwidget://refresh/" + widget));
        PendingIntent reload = PendingIntent.getBroadcast(c, widget, refresh, flags);
        PendingIntent root = tapToRefresh && RefreshJob.hasSource(c) ? reload : open;
        if (CYCLE.equals(m)) {
            Intent next = new Intent(c, Widget.class).setAction(ACTION_NEXT).putExtra(ID, widget)
                    .setData(Uri.parse("codexlimitwidget://next/" + widget));
            root = PendingIntent.getBroadcast(c, widget, next, flags);
        }
        v.setOnClickPendingIntent(0x7f03000b, root);
        v.setContentDescription(0x7f03000b, CYCLE.equals(m) ? title + " · " + label(loc, "profile_tap_next") : title);
        if (!tapToRefresh) {
            v.setContentDescription(0x7f03000a, label(loc, "refresh_now"));
            v.setOnClickPendingIntent(0x7f03000a, reload);
        }
    }

    private static List<String> visible(Context c) {
        LinkedHashSet<String> ids = new LinkedHashSet<>();
        for (int widget : widgetIds(c)) {
            if (comparison(mode(c, widget))) ids.addAll(comparisonIds(c, widget));
            else ids.add(widgetProfile(c, widget));
        }
        if (ids.isEmpty()) ids.add(active(c));
        ids.remove(NONE);
        return new ArrayList<>(ids);
    }

    static boolean anySource(Context c) {
        for (String id : visible(c)) if (RefreshJob.hasSource(new Scope(app(c), id, 0))) return true;
        return false;
    }

    static void refreshForJob(Context c, JobParameters job) {
        int only = job.getExtras().getInt("compare_widget", 0);
        if (only != 0 && (!ownsWidget(c, only) || !comparison(mode(c, only)))) return;
        refreshList(c, only == 0 ? visible(c) : comparisonIds(c, only));
    }

    static void refreshVisible(Context c) { refreshList(c, visible(c)); }

    private static void refreshList(Context c, List<String> ids) {
        if (ids.isEmpty()) return;
        int cursor = Math.floorMod(nextSlot, ids.size());
        long deadline = SystemClock.elapsedRealtime() + 30000;
        for (int n = 0; n < ids.size() && !Thread.currentThread().isInterrupted()
                && SystemClock.elapsedRealtime() < deadline; n++) {
            Context s = new Scope(app(c), ids.get(cursor), 0);
            cursor = (cursor + 1) % ids.size();
            if (!allowed(s) || !RefreshJob.hasSource(s)) continue;
            try { RefreshJob.refresh(s); }
            catch (Exception ignored) { /* one unavailable profile must not block the rest */ }
        }
        nextSlot = cursor;
    }
}
