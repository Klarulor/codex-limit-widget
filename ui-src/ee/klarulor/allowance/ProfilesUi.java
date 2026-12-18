package ee.klarulor.allowance;

import android.app.AlertDialog;
import android.content.DialogInterface;
import android.view.View;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.Toast;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Map;

final class ProfilesUi {
    private final Main a;
    ProfilesUi(Main activity) { a = activity; }
    String s(String key) { return Profiles.label(a, key); }

    void bind(Button switcher, Button add, Button manage, Button widgets) {
        switcher.setText(s("profile_current") + " · " + Profiles.name(a, Profiles.profile(a)));
        add.setText(s("profile_add"));
        manage.setText(s("profile_manage"));
        widgets.setText(s("profile_widgets"));
        switcher.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { select(); }
        });
        add.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { editName(null); }
        });
        manage.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { manage(); }
        });
        widgets.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { widgetList(); }
        });
    }

    private void changed(boolean recreate) {
        Widget.show(a);
        RefreshJob.schedule(a);
        if (recreate && !a.isFinishing() && !a.isDestroyed()) a.recreate();
    }

    private String[] names(ArrayList<String> ids) {
        String[] result = new String[ids.size()];
        for (int i = 0; i < ids.size(); i++) result[i] = Profiles.name(a, ids.get(i));
        return result;
    }

    private void select() {
        final ArrayList<String> ids = new ArrayList<>(Profiles.list(a).keySet());
        new AlertDialog.Builder(a).setTitle(s("profile_select"))
                .setSingleChoiceItems(names(ids), ids.indexOf(Profiles.profile(a)), new DialogInterface.OnClickListener() {
                    @Override public void onClick(DialogInterface d, int index) {
                        d.dismiss();
                        if (!ids.get(index).equals(Profiles.profile(a)) && Profiles.setActive(a, ids.get(index))) changed(true);
                    }
                }).setNegativeButton(android.R.string.cancel, null).show();
    }

    private void editName(final String id) {
        final EditText input = new EditText(a);
        input.setSingleLine(true);
        input.setHint(s("profile_name"));
        input.setFilters(new android.text.InputFilter[]{ new android.text.InputFilter.LengthFilter(60) });
        if (id != null) {
            input.setText(Profiles.name(a, id));
            input.setSelection(input.length());
        }
        LinearLayout form = new LinearLayout(a);
        int p = Math.round(20 * a.getResources().getDisplayMetrics().density);
        form.setPadding(p, 0, p, 0);
        form.addView(input, new LinearLayout.LayoutParams(-1, -2));
        final AlertDialog dialog = new AlertDialog.Builder(a)
                .setTitle(s(id == null ? "profile_add" : "profile_rename")).setView(form)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, null).create();
        dialog.show();
        dialog.getButton(DialogInterface.BUTTON_POSITIVE).setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                String name = input.getText().toString().trim();
                if (name.isEmpty()) { input.setError(s("profile_name_error")); return; }
                if (id == null) {
                    Profiles.setActive(a, Profiles.create(a, name));
                } else {
                    Profiles.rename(a, id, name);
                }
                dialog.dismiss();
                changed(true);
            }
        });
    }

    private void manage() {
        final ArrayList<String> ids = new ArrayList<>(Profiles.list(a).keySet());
        new AlertDialog.Builder(a).setTitle(s("profile_manage"))
                .setItems(names(ids), new DialogInterface.OnClickListener() {
                    @Override public void onClick(DialogInterface d, int index) { actions(ids.get(index)); }
                }).setNegativeButton(android.R.string.cancel, null).show();
    }

    private void actions(final String id) {
        String[] labels = Profiles.DEFAULT.equals(id) ? new String[]{s("profile_rename")}
                : new String[]{s("profile_rename"), s("profile_remove")};
        new AlertDialog.Builder(a).setTitle(Profiles.name(a, id))
                .setItems(labels, new DialogInterface.OnClickListener() {
                    @Override public void onClick(DialogInterface d, int action) {
                        if (action == 0) editName(id); else confirmRemoval(id);
                    }
                }).setNegativeButton(android.R.string.cancel, null).show();
    }

    private void confirmRemoval(final String id) {
        new AlertDialog.Builder(a).setTitle(s("profile_remove"))
                .setMessage(Profiles.name(a, id) + "\n\n" + s("profile_remove_detail"))
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(s("profile_remove"), new DialogInterface.OnClickListener() {
                    @Override public void onClick(DialogInterface d, int which) {
                        new Thread(new Runnable() {
                            @Override public void run() {
                                boolean ok;
                                try { ok = Profiles.remove(a, id); }
                                catch (IOException | RuntimeException e) { ok = false; }
                                final boolean removed = ok;
                                a.runOnUiThread(new Runnable() {
                                    @Override public void run() {
                                        if (removed) changed(true);
                                        else Toast.makeText(a, s("profile_remove_error"), Toast.LENGTH_SHORT).show();
                                    }
                                });
                            }
                        }, "codex-profile-remove").start();
                    }
                }).show();
    }

    private String modeTitle(int id) {
        String x = Profiles.mode(a, id);
        if (Profiles.FOLLOW.equals(x)) return s("profile_follow");
        if (Profiles.CYCLE.equals(x)) return s("profile_cycle") + " · " + Profiles.name(a, Profiles.widgetProfile(a, id));
        if (Profiles.comparison(x)) return s(Profiles.STACK.equals(x) ? "profile_stack" : "profile_segments")
                + " · " + Profiles.comparisonIds(a, id).size();
        if (x.startsWith(Profiles.PIN)) return Profiles.name(a, Profiles.widgetProfile(a, id));
        return s("profile_none");
    }

    private void widgetList() {
        final int[] ids = Profiles.widgetIds(a);
        if (ids.length == 0) {
            new AlertDialog.Builder(a).setTitle(s("profile_widgets")).setMessage(s("profile_no_widgets"))
                    .setPositiveButton(android.R.string.ok, null).show();
            return;
        }
        String[] rows = new String[ids.length];
        for (int i = 0; i < ids.length; i++) rows[i] = s("profile_widget") + " #" + ids[i] + " · " + modeTitle(ids[i]);
        new AlertDialog.Builder(a).setTitle(s("profile_widgets"))
                .setItems(rows, new DialogInterface.OnClickListener() {
                    @Override public void onClick(DialogInterface d, int index) { widgetMode(ids[index]); }
                }).setNegativeButton(android.R.string.cancel, null).show();
    }

    private void comparisonProfiles(final int widget, final String mode) {
        final ArrayList<String> ids = new ArrayList<>(Profiles.list(a).keySet());
        ArrayList<String> old = Profiles.comparisonIds(a, widget);
        final boolean[] selected = new boolean[ids.size()];
        for (int i = 0; i < ids.size(); i++) selected[i] = old.isEmpty() || old.contains(ids.get(i));
        final AlertDialog dialog = new AlertDialog.Builder(a).setTitle(s("profile_compare_select"))
                .setMultiChoiceItems(names(ids), selected, new DialogInterface.OnMultiChoiceClickListener() {
                    @Override public void onClick(DialogInterface d, int index, boolean value) {
                        selected[index] = value;
                    }
                }).setPositiveButton(android.R.string.ok, null).setNegativeButton(android.R.string.cancel, null).create();
        dialog.show();
        dialog.getButton(DialogInterface.BUTTON_POSITIVE).setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                ArrayList<String> chosen = new ArrayList<>();
                for (int i = 0; i < selected.length; i++) if (selected[i]) chosen.add(ids.get(i));
                if (chosen.isEmpty()) {
                    Toast.makeText(a, s("profile_compare_empty"), Toast.LENGTH_SHORT).show();
                    return;
                }
                Profiles.setComparison(a, widget, mode, chosen);
                dialog.dismiss();
                changed(false);
            }
        });
    }

    private void widgetMode(final int widget) {
        Map<String,String> names = Profiles.list(a);
        final ArrayList<String> values = new ArrayList<>();
        final ArrayList<String> labels = new ArrayList<>();
        values.add(Profiles.FOLLOW); labels.add(s("profile_follow"));
        values.add(Profiles.CYCLE); labels.add(s("profile_cycle"));
        values.add(Profiles.STACK); labels.add(s("profile_stack"));
        values.add(Profiles.SEGMENTS); labels.add(s("profile_segments"));
        for (String id : names.keySet()) {
            values.add(Profiles.PIN + id);
            labels.add(s("profile_pin") + " · " + Profiles.name(a, id));
        }
        new AlertDialog.Builder(a).setTitle(s("profile_widget") + " #" + widget)
                .setSingleChoiceItems(labels.toArray(new String[0]), values.indexOf(Profiles.mode(a, widget)),
                        new DialogInterface.OnClickListener() {
                            @Override public void onClick(DialogInterface d, int index) {
                                String m = values.get(index);
                                d.dismiss();
                                if (Profiles.comparison(m)) { comparisonProfiles(widget, m); return; }
                                Profiles.setMode(a, widget, m);
                                changed(false);
                                Toast.makeText(a, s("profile_widget_saved"), Toast.LENGTH_SHORT).show();
                            }
                        }).setNegativeButton(android.R.string.cancel, null).show();
    }
}
