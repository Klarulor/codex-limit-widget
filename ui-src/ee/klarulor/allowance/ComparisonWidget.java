package ee.klarulor.allowance;

import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import android.view.View;
import android.widget.RemoteViews;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONObject;

/** Independent account samples: no averaging and no common limit. */
final class ComparisonWidget {
    private static final int STACK = 0x7f040008, SEGMENTED = 0x7f040009;
    private static final int ROW_GREEN = 0x7f04000a, ROW_PURPLE = 0x7f04000b;
    private static final int HEADING = 0x7f04000c, SEG_GREEN = 0x7f04000d, SEG_PURPLE = 0x7f04000e;
    private static final int LIST = 0x7f03000e, STATIC_LIST = 0x7f03000f;
    private static final int GROUP_GREEN = 0x7f030010, GROUP_PURPLE = 0x7f030011;
    private static final int LABEL = 0x7f030012, BAR = 0x7f030013, PERCENT = 0x7f030014;
    private static final int EMPTY = 0x7f030015, TOOLBAR = 0x7f030016;
    private static final int BG = 0x7f030004, TITLE = 0x7f03000d, ROOT = 0x7f03000b, REFRESH = 0x7f03000a;

    private static class Sample {
        final String name;
        final JSONObject data;
        Sample(String name, JSONObject data) { this.name = name; this.data = data; }
        int percent(boolean weekly) {
            JSONObject window = Data.window(data, weekly ? 10080 : 300);
            if (window == null || window.isNull("remaining")) return -1;
            return Math.max(0, Math.min(100, window.optInt("remaining", 0)));
        }
    }

    private static class NewCollections {
        static void apply(RemoteViews widget, List<RemoteViews> rows) {
            RemoteViews.RemoteCollectionItems.Builder b = new RemoteViews.RemoteCollectionItems.Builder()
                    .setHasStableIds(false).setViewTypeCount(3);
            long id = 1;
            for (RemoteViews row : rows) b.addItem(id++, row);
            widget.setRemoteAdapter(LIST, b.build());
        }
    }

    private ComparisonWidget() {}

    static RemoteViews render(Context c, float w, float h) {
        Context loc = Language.wrap(c);
        int widgetId = Profiles.widgetId(c);
        String mode = Profiles.mode(c, widgetId);
        boolean segments = Profiles.SEGMENTS.equals(mode);
        String pkg = c.getPackageName();
        int shape = Widget.shapes[Widget.shape(c)];
        RemoteViews v = new RemoteViews(pkg, segments ? SEGMENTED : STACK);
        v.setViewVisibility(BG, shape == 0 ? View.INVISIBLE : View.VISIBLE);
        WidgetBackground.paint(c, v, shape, w, h);
        v.setViewVisibility(TOOLBAR, h > 0 && h < 70 ? View.GONE : View.VISIBLE);
        v.setTextViewText(TITLE, Profiles.label(loc, "profile_compare"));
        v.setTextColor(TITLE, contextInk(c, shape != 0));
        v.setTextColor(REFRESH, contextInk(c, shape != 0));
        Intent tap = new Intent(c, Widget.class).setAction(Profiles.ACTION_REFRESH)
                .setData(Uri.parse("codexlimitwidget://refresh/" + widgetId))
                .putExtra(Profiles.ID, widgetId);
        PendingIntent refresh = PendingIntent.getBroadcast(c, widgetId, tap,
                PendingIntent.FLAG_IMMUTABLE | PendingIntent.FLAG_UPDATE_CURRENT);
        v.setOnClickPendingIntent(ROOT, refresh);
        v.setOnClickPendingIntent(REFRESH, refresh);
        v.setContentDescription(REFRESH, Profiles.label(loc, "refresh_now"));

        List<Sample> samples = new ArrayList<>();
        for (String id : Profiles.comparisonIds(c, widgetId)) {
            samples.add(new Sample(Profiles.name(loc, id), Data.load(Profiles.forProfile(c, id))));
        }
        v.setTextViewText(EMPTY, Profiles.label(loc, "profile_compare_empty"));
        v.setTextColor(EMPTY, contextInk(c, shape != 0));
        v.setViewVisibility(EMPTY, samples.isEmpty() ? View.VISIBLE : View.GONE);
        if (segments) {
            v.removeAllViews(GROUP_GREEN);
            v.removeAllViews(GROUP_PURPLE);
            for (Sample sample : samples) {
                v.addView(GROUP_GREEN, item(pkg, sample, false, true, contextInk(c, shape != 0)));
                v.addView(GROUP_PURPLE, item(pkg, sample, true, true, contextInk(c, shape != 0)));
            }
        } else {
            List<RemoteViews> rows = new ArrayList<>();
            int ink = contextInk(c, shape != 0);
            if (!samples.isEmpty()) {
                rows.add(heading(pkg, Profiles.label(loc, "five_hours"), ink));
                for (Sample sample : samples) rows.add(item(pkg, sample, false, false, ink));
                rows.add(heading(pkg, Profiles.label(loc, "week"), ink));
                for (Sample sample : samples) rows.add(item(pkg, sample, true, false, ink));
            }
            if (Build.VERSION.SDK_INT >= 31) {
                v.setViewVisibility(LIST, View.VISIBLE);
                v.setViewVisibility(STATIC_LIST, View.GONE);
                NewCollections.apply(v, rows);
            } else {
                v.setViewVisibility(LIST, View.GONE);
                v.setViewVisibility(STATIC_LIST, View.VISIBLE);
                v.removeAllViews(STATIC_LIST);
                for (RemoteViews row : rows) v.addView(STATIC_LIST, row);
            }
        }
        return v;
    }

    private static int contextInk(Context c, boolean background) {
        int base = c.getColor(WidgetBackground.CARD);
        android.content.SharedPreferences prefs = Data.prefs(c);
        if (!background || !prefs.contains(BackgroundPalette.COLOR)) return c.getColor(0x7f010001);
        int alpha = prefs.getInt(BackgroundPalette.OPACITY, BackgroundPalette.DEFAULT_OPACITY);
        return BackgroundPalette.lightInk(prefs.getInt(BackgroundPalette.COLOR, base), alpha, base)
                ? 0xfff8faff : 0xff131720;
    }

    private static RemoteViews heading(String pkg, String label, int ink) {
        RemoteViews r = new RemoteViews(pkg, HEADING);
        r.setTextViewText(LABEL, label);
        r.setTextColor(LABEL, ink);
        return r;
    }

    private static RemoteViews item(String pkg, Sample model, boolean weekly, boolean segment, int ink) {
        RemoteViews r = new RemoteViews(pkg, segment ? (weekly ? SEG_PURPLE : SEG_GREEN) : (weekly ? ROW_PURPLE : ROW_GREEN));
        int available = model.percent(weekly);
        String percent = available < 0 ? "—" : available + "%";
        r.setTextViewText(LABEL, segment ? model.name + " " + percent : model.name);
        r.setTextColor(LABEL, ink);
        if (!segment) {
            r.setTextViewText(PERCENT, percent);
            r.setTextColor(PERCENT, ink);
        }
        r.setProgressBar(BAR, 100, Math.max(0, available), false);
        r.setContentDescription(BAR, model.name + " · " + percent);
        return r;
    }
}
