package ee.klarulor.allowance;

import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Build;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.util.ArrayList;

/** Sectioned settings screen. Reuses all of Main's existing actions and status views. */
final class SettingsUi {
    private final Main a;
    private final boolean dark;
    private final int page, surface, raised, text, muted, accent, primary, onPrimary, chip, ripple;

    private SettingsUi(Main activity) {
        a = activity;
        dark = (a.getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK)
                == Configuration.UI_MODE_NIGHT_YES;
        page = dark ? 0xff101115 : 0xfff3f4f8;
        surface = dark ? 0xff1d1e24 : Color.WHITE;
        raised = dark ? 0xff292b36 : 0xfff2f4fa;
        text = dark ? 0xfff0f0f6 : 0xff1a1b26;
        muted = dark ? 0xffc2c3d0 : 0xff555a6b;
        accent = dark ? 0xffbdd0ff : 0xff1e4fae;
        primary = dark ? 0xffb7ccff : 0xff2457c1;
        onPrimary = dark ? 0xff142958 : Color.WHITE;
        chip = dark ? 0xff2e3b60 : 0xffe6eeff;
        ripple = dark ? 0x24ffffff : 0x221f52b8;
    }

    static void apply(Main a, LinearLayout original) {
        new SettingsUi(a).arrange(original);
    }

    private int dp(float value) {
        return Math.round(value * a.getResources().getDisplayMetrics().density);
    }

    private String s(String name) {
        int id = a.getResources().getIdentifier(name, "string", a.getResources().getResourcePackageName(0x7f050023));
        return id == 0 ? "" : a.getString(id);
    }

    private boolean matches(View v, String name) {
        return v instanceof TextView && s(name).contentEquals(((TextView) v).getText());
    }

    private LinearLayout column() {
        LinearLayout l = new LinearLayout(a);
        l.setOrientation(LinearLayout.VERTICAL);
        return l;
    }

    private GradientDrawable rounded(int fill, int radius) {
        GradientDrawable d = new GradientDrawable();
        d.setCornerRadius(dp(radius));
        d.setColor(fill);
        return d;
    }

    private TextView words(CharSequence label, float size, int color, boolean strong) {
        TextView t = new TextView(a);
        t.setText(label);
        t.setTextColor(color);
        t.setTextSize(size);
        t.setTypeface(Typeface.create(strong ? "sans-serif-medium" : "sans-serif", Typeface.NORMAL));
        return t;
    }

    private void add(LinearLayout target, View child, int top) {
        if (child == null) return;
        if (child.getParent() instanceof ViewGroup) ((ViewGroup) child.getParent()).removeView(child);
        LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(-1, -2);
        p.topMargin = dp(top);
        target.addView(child, p);
    }

    private void button(LinearLayout target, Button b, boolean filled, int top) {
        if (b == null) return;
        b.setAllCaps(false);
        b.setTextSize(15);
        b.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        b.setTextColor(filled ? onPrimary : text);
        b.setGravity(filled ? Gravity.CENTER : Gravity.CENTER_VERTICAL | Gravity.START);
        b.setPadding(dp(16), dp(10), dp(16), dp(10));
        b.setMinHeight(dp(50));
        b.setMinimumHeight(dp(50));
        b.setStateListAnimator(null);
        b.setBackground(new RippleDrawable(ColorStateList.valueOf(ripple),
                rounded(filled ? primary : raised, 15), rounded(Color.WHITE, 15)));
        add(target, b, top);
    }

    private void status(LinearLayout target, TextView view) {
        if (view == null) return;
        view.setTextColor(muted);
        view.setTextSize(14);
        view.setPadding(0, 0, 0, 0);
        add(target, view, 6);
    }

    private LinearLayout card(LinearLayout parent) {
        LinearLayout c = column();
        c.setBackground(rounded(surface, 24));
        c.setPadding(dp(16), dp(15), dp(16), dp(16));
        add(parent, c, 10);
        return c;
    }

    private void section(LinearLayout l, String name, int margin) {
        TextView title = words(s(name), 18, text, true);
        if (Build.VERSION.SDK_INT >= 28) title.setAccessibilityHeading(true);
        title.setPadding(dp(5), 0, 0, 0);
        add(l, title, margin);
    }

    private void step(LinearLayout parent, int number, String title, String detail,
                      TextView state, Button action, boolean prominent) {
        LinearLayout line = new LinearLayout(a);
        line.setGravity(Gravity.TOP);
        line.setOrientation(LinearLayout.HORIZONTAL);
        TextView mark = words(Integer.toString(number), 14, accent, true);
        mark.setGravity(Gravity.CENTER);
        mark.setBackground(rounded(chip, 18));
        mark.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
        line.addView(mark, new LinearLayout.LayoutParams(dp(32), dp(32)));
        LinearLayout content = column();
        LinearLayout.LayoutParams contentParams = new LinearLayout.LayoutParams(0, -2, 1f);
        contentParams.setMarginStart(dp(12));
        line.addView(content, contentParams);
        TextView heading = words(s(title), 17, text, true);
        heading.setPadding(0, dp(4), 0, 0);
        if (Build.VERSION.SDK_INT >= 28) heading.setAccessibilityHeading(true);
        add(content, heading, 0);
        add(content, words(s(detail), 14, muted, false), 4);
        status(content, state);
        button(content, action, prominent, 9);
        add(parent, line, number == 1 ? 0 : 16);
    }

    private int barLayoutMode() {
        int value = Data.prefs(a).getInt(BarLayout.PREFERENCE, BarLayout.AUTO);
        return value >= BarLayout.AUTO && value <= BarLayout.STACKED ? value : BarLayout.AUTO;
    }

    private void barLayout(LinearLayout parent) {
        final Button control = new Button(a);
        final String[] choices = {s("ui_bar_auto"), s("ui_bar_horizontal"), s("ui_bar_vertical")};
        final String title = s("ui_bar_layout");
        control.setText(title + " · " + choices[barLayoutMode()]);
        control.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                new AlertDialog.Builder(a).setTitle(title)
                        .setSingleChoiceItems(choices, barLayoutMode(), new DialogInterface.OnClickListener() {
                            @Override public void onClick(DialogInterface dialog, int mode) {
                                if (mode >= 0 && mode < choices.length) {
                                    Data.prefs(a).edit().putInt(BarLayout.PREFERENCE, mode).apply();
                                    control.setText(title + " · " + choices[mode]);
                                    Widget.show(a);
                                }
                                dialog.dismiss();
                            }
                        })
                        .setNegativeButton(android.R.string.cancel, null).show();
            }
        });
        button(parent, control, false, 5);
        TextView hint = words(s("ui_bar_hint"), 13, muted, false);
        hint.setPadding(dp(6), 0, dp(6), 0);
        add(parent, hint, 5);
    }

    private void arrange(LinearLayout original) {
        ScrollView scroll = original.getParent() instanceof ScrollView
                ? (ScrollView) original.getParent() : null;
        if (scroll == null) return;
        Button refresh = null, advancedToggle = null;
        LinearLayout advanced = null;
        ArrayList<Button> appearance = new ArrayList<>();
        ArrayList<Button> general = new ArrayList<>();
        int section = 0;
        for (int i = 0; i < original.getChildCount(); i++) {
            View v = original.getChildAt(i);
            if (v instanceof Button) {
                Button b = (Button) v;
                if (b == a.localLogin || b == a.localLogout || b == a.periodButton) continue;
                if (matches(v, "refresh_now")) refresh = b;
                else if (matches(v, "settings_advanced")) advancedToggle = b;
                else if (section == 1) appearance.add(b);
                else general.add(b);
            } else if (v instanceof LinearLayout) {
                advanced = (LinearLayout) v;
            } else if (matches(v, "widget_appearance")) section = 1;
            else if (v == a.localState || matches(v, "local_title")
                    || matches(v, "settings_general") || matches(v, "settings_updates")) section = 2;
        }
        // If a future layout changes the required widgets, retain the functional original.
        if (refresh == null || a.periodButton == null || advanced == null) return;
        original.removeAllViews();
        original.setBackground(null);
        original.setPadding(0, 0, 0, 0);
        LinearLayout body = column();
        body.setPadding(dp(16), dp(24), dp(16), dp(32));
        original.addView(body, new LinearLayout.LayoutParams(-1, -2));
        original.setGravity(Gravity.TOP | Gravity.CENTER_HORIZONTAL);
        scroll.setBackgroundColor(page);
        scroll.setVerticalScrollBarEnabled(false);
        scroll.setClipToPadding(false);
        scroll.addOnLayoutChangeListener(new View.OnLayoutChangeListener() {
            @Override public void onLayoutChange(View view, int left, int top, int right, int bottom,
                    int oldLeft, int oldTop, int oldRight, int oldBottom) {
                sizeChanged(view, left, top, right, bottom, oldLeft, oldTop, oldRight, oldBottom);
            }
        });
        scroll.setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() {
            @Override public WindowInsets onApplyWindowInsets(View view, WindowInsets raw) {
                return insets(view, raw);
            }
        });
        scroll.requestApplyInsets();
        if (Build.VERSION.SDK_INT < 35) {
            a.getWindow().setStatusBarColor(page);
            a.getWindow().setNavigationBarColor(page);
        }
        if (Build.VERSION.SDK_INT >= 30 && a.getWindow().getInsetsController() != null) {
            int flags = android.view.WindowInsetsController.APPEARANCE_LIGHT_STATUS_BARS
                    | android.view.WindowInsetsController.APPEARANCE_LIGHT_NAVIGATION_BARS;
            a.getWindow().getInsetsController().setSystemBarsAppearance(dark ? 0 : flags, flags);
        } else {
            a.getWindow().getDecorView().setSystemUiVisibility(dark ? 0
                    : View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR | View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR);
        }
        TextView brand = words("Codex Limit Widget", 31, text, true);
        if (Build.VERSION.SDK_INT >= 28) brand.setAccessibilityHeading(true);
        add(body, brand, 6);
        add(body, words(s("ui_tagline"), 15, muted, false), 7);

        section(body, "profile_section", 25);
        LinearLayout profiles = card(body);
        Button switcher = new Button(a);
        Button addProfile = new Button(a);
        Button manageProfiles = new Button(a);
        Button widgetProfiles = new Button(a);
        new ProfilesUi(a).bind(switcher, addProfile, manageProfiles, widgetProfiles);
        button(profiles, switcher, true, 0);
        button(profiles, addProfile, false, 6);
        button(profiles, manageProfiles, false, 6);
        button(profiles, widgetProfiles, false, 6);
        add(profiles, words(s("profile_help"), 13, muted, false), 7);

        section(body, "ui_get_started", 22);
        LinearLayout guide = card(body);
        if (a.localLogin != null) {
            step(guide, 1, "ui_sign_in", "ui_sign_in_detail", a.localState, a.localLogin, true);
        } else {
            step(guide, 1, "ui_sign_in", "ui_no_runtime", null, null, false);
        }
        step(guide, 2, "refresh_now", "ui_refresh_detail", a.info, refresh, false);
        step(guide, 3, "refresh_interval", "ui_interval_detail", null, a.periodButton, false);

        if (!appearance.isEmpty()) {
            section(body, "widget_appearance", 22);
            LinearLayout looks = card(body);
            barLayout(looks);
            Button background = new Button(a);
            BackgroundSettings.bind(a, background);
            button(looks, background, false, 8);
            for (Button v : appearance) button(looks, v, false, 5);
        }
        if (!general.isEmpty() || a.localLogout != null) {
            section(body, "settings_general", 22);
            LinearLayout other = card(body);
            for (Button v : general) button(other, v, false, 5);
            button(other, a.localLogout, false, 5);
        }

        if (advancedToggle != null) {
            section(body, "ui_advanced", 22);
            LinearLayout extra = card(body);
            button(extra, advancedToggle, false, 0);
            if (advancedToggle.getText().length() > 0) {
                advancedToggle.setText(s("ui_advanced_action"));
            }
            ArrayList<View> children = new ArrayList<>();
            for (int i = 0; i < advanced.getChildCount(); i++) children.add(advanced.getChildAt(i));
            for (View v : children) {
                if (v instanceof Button) button(advanced, (Button) v, false, 7);
                else if (v instanceof EditText) {
                    EditText input = (EditText) v;
                    input.setTextColor(text);
                    input.setHintTextColor(muted);
                    input.setBackground(rounded(raised, 12));
                    input.setPadding(dp(12), dp(10), dp(12), dp(10));
                    add(advanced, input, 8);
                } else if (v instanceof TextView) status(advanced, (TextView) v);
            }
            add(extra, advanced, 8);
        }
    }

    private WindowInsets insets(View view, WindowInsets insets) {
        if (Build.VERSION.SDK_INT >= 30) {
            android.graphics.Insets bars = insets.getInsets(WindowInsets.Type.systemBars()
                    | WindowInsets.Type.displayCutout());
            view.setPadding(bars.left, bars.top, bars.right, bars.bottom);
        } else {
            view.setPadding(insets.getSystemWindowInsetLeft(), insets.getSystemWindowInsetTop(),
                    insets.getSystemWindowInsetRight(), insets.getSystemWindowInsetBottom());
        }
        return insets;
    }

    private void sizeChanged(View v, int left, int top, int right, int bottom, int oldLeft,
                             int oldTop, int oldRight, int oldBottom) {
        ScrollView scroll = (ScrollView) v;
        LinearLayout outer = (LinearLayout) scroll.getChildAt(0);
        View body = outer.getChildAt(0);
        if (body == null) return;
        int available = right - left - v.getPaddingLeft() - v.getPaddingRight();
        if (available < 1) return;
        int width = Math.min(available, dp(610));
        if (body.getLayoutParams().width != width) {
            LinearLayout.LayoutParams p = (LinearLayout.LayoutParams) body.getLayoutParams();
            p.width = width;
            body.setLayoutParams(p);
        }
    }
}
