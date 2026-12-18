package ee.klarulor.allowance;

import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.text.Editable;
import android.text.InputFilter;
import android.text.InputType;
import android.text.TextWatcher;
import android.view.Gravity;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;

/** Color, saturation, brightness and opacity controls with a live sample. */
final class BackgroundSettings {
    private final Main a;
    private final SharedPreferences p;
    private final Button row;
    private final int theme;
    private final float[] hsv = new float[3];
    private boolean custom, busy;
    private int alpha;
    private TextView preview, alphaLabel;
    private EditText hex;
    private SeekBar hue, saturation, value;

    private BackgroundSettings(Main activity, Button control) {
        a = activity;
        row = control;
        p = Data.prefs(a);
        theme = a.getColor(WidgetBackground.CARD);
        custom = p.contains(BackgroundPalette.COLOR);
        alpha = BackgroundPalette.limit(p.getInt(BackgroundPalette.OPACITY, BackgroundPalette.DEFAULT_OPACITY));
        Color.colorToHSV(p.getInt(BackgroundPalette.COLOR, theme), hsv);
    }

    static void bind(final Main a, final Button button) {
        new BackgroundSettings(a, button).updateRow();
        button.setOnClickListener(new android.view.View.OnClickListener() {
            @Override public void onClick(android.view.View v) {
                new BackgroundSettings(a, button).show();
            }
        });
    }

    private String s(String name) {
        int pkg = 0x7f050023; // an existing ID in the compiled resource package
        int id = a.getResources().getIdentifier(name, "string", a.getResources().getResourcePackageName(pkg));
        return id == 0 ? name : a.getString(id);
    }

    private int dp(int n) { return Math.round(n * a.getResources().getDisplayMetrics().density); }
    private int rgb() { return custom ? Color.HSVToColor(hsv) : theme; }

    private void updateRow() {
        row.setText(s("ui_background") + " · " + (custom ? BackgroundPalette.hex(rgb()) : s("ui_background_auto"))
                + " · " + alpha + "%");
    }

    private GradientDrawable chip(int color, int radius) {
        GradientDrawable d = new GradientDrawable();
        d.setCornerRadius(dp(radius)); d.setColor(color);
        return d;
    }

    private LinearLayout group() {
        LinearLayout l = new LinearLayout(a);
        l.setOrientation(LinearLayout.VERTICAL);
        return l;
    }

    private TextView label(LinearLayout l, String text) {
        TextView t = new TextView(a);
        t.setText(text); t.setTextSize(13); t.setPadding(0, dp(7), 0, 0);
        l.addView(t);
        return t;
    }

    private void render() {
        int src = rgb();
        preview.setBackground(chip(BackgroundPalette.argb(src, alpha), 16));
        preview.setTextColor(BackgroundPalette.lightInk(src, alpha, theme) ? Color.WHITE : 0xff131720);
        alphaLabel.setText(s("ui_opacity") + " · " + alpha + "%");
        if (!busy) {
            busy = true;
            String value = BackgroundPalette.hex(src);
            if (!value.contentEquals(hex.getText())) {
                hex.setText(value);
                hex.setSelection(value.length());
            }
            busy = false;
        }
    }

    private SeekBar control(LinearLayout l, final int k, int max, int selected, String description) {
        SeekBar slider = new SeekBar(a);
        slider.setMax(max); slider.setProgress(selected);
        slider.setContentDescription(description);
        l.addView(slider, new LinearLayout.LayoutParams(-1, dp(39)));
        slider.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override public void onProgressChanged(SeekBar s, int progress, boolean fromUser) {
                if (!fromUser || busy) return;
                if (k == 3) alpha = progress;
                else {
                    custom = true;
                    hsv[k] = k == 0 ? progress : progress / 100f;
                }
                render();
            }
            @Override public void onStartTrackingTouch(SeekBar s) {}
            @Override public void onStopTrackingTouch(SeekBar s) {}
        });
        return slider;
    }

    private void commit() {
        SharedPreferences.Editor e = p.edit().putInt(BackgroundPalette.OPACITY, alpha);
        if (custom) e.putInt(BackgroundPalette.COLOR, rgb()); else e.remove(BackgroundPalette.COLOR);
        e.apply();
        updateRow();
        Widget.show(a);
    }

    private void show() {
        LinearLayout content = group();
        content.setPadding(dp(20), dp(12), dp(20), dp(12));
        ScrollView scroll = new ScrollView(a);
        scroll.addView(content);

        LinearLayout previewBase = group();
        GradientDrawable backdrop = new GradientDrawable(GradientDrawable.Orientation.TL_BR,
                new int[]{0xffa4b9d1, 0xff75869b, 0xffc7acd0});
        backdrop.setCornerRadius(dp(18));
        previewBase.setBackground(backdrop);
        previewBase.setPadding(dp(10), dp(9), dp(10), dp(9));
        content.addView(previewBase);
        preview = new TextView(a);
        preview.setText("5h  82%   ·   7d  64%");
        preview.setContentDescription(s("ui_background_preview"));
        preview.setTextSize(17);
        preview.setGravity(Gravity.CENTER);
        previewBase.addView(preview, new LinearLayout.LayoutParams(-1, dp(47)));

        label(content, s("ui_background_hint"));
        label(content, s("ui_hex_color"));
        hex = new EditText(a);
        hex.setSingleLine(true); hex.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_CAP_CHARACTERS);
        hex.setFilters(new InputFilter[]{new InputFilter.LengthFilter(7)});
        hex.setTextSize(15);
        content.addView(hex);

        label(content, s("ui_hue"));
        hue = control(content, 0, 359, Math.round(hsv[0]) % 360, s("ui_hue"));
        label(content, s("ui_saturation"));
        saturation = control(content, 1, 100, Math.round(hsv[1] * 100), s("ui_saturation"));
        label(content, s("ui_value"));
        value = control(content, 2, 100, Math.round(hsv[2] * 100), s("ui_value"));
        alphaLabel = label(content, s("ui_opacity"));
        control(content, 3, 100, alpha, s("ui_opacity"));
        render();

        hex.addTextChangedListener(new TextWatcher() {
            @Override public void beforeTextChanged(CharSequence s, int start, int count, int after) {}
            @Override public void onTextChanged(CharSequence s, int start, int before, int count) {
                if (busy) return;
                Integer color = BackgroundPalette.parse(s.toString());
                if (color == null) return;
                custom = true;
                Color.colorToHSV(color, hsv);
                busy = true;
                hue.setProgress(Math.round(hsv[0]) % 360);
                saturation.setProgress(Math.round(hsv[1] * 100));
                value.setProgress(Math.round(hsv[2] * 100));
                render();
                busy = false;
            }
            @Override public void afterTextChanged(Editable e) {}
        });
        content.setFocusableInTouchMode(true);
        content.requestFocus();
        final AlertDialog dialog = new AlertDialog.Builder(a).setTitle(s("ui_background")).setView(scroll)
                .setNegativeButton(android.R.string.cancel, null)
                .setNeutralButton(s("ui_background_reset"), new DialogInterface.OnClickListener() {
                    @Override public void onClick(DialogInterface d, int which) {
                        custom = false;
                        alpha = BackgroundPalette.DEFAULT_OPACITY;
                        commit();
                    }
                })
                .setPositiveButton(s("ui_background_apply"), null).create();
        dialog.getWindow().setSoftInputMode(android.view.WindowManager.LayoutParams.SOFT_INPUT_STATE_ALWAYS_HIDDEN);
        dialog.show();
        dialog.getButton(DialogInterface.BUTTON_POSITIVE).setOnClickListener(new android.view.View.OnClickListener() {
            @Override public void onClick(android.view.View v) {
                if (BackgroundPalette.parse(hex.getText().toString()) == null) {
                    hex.setError(s("ui_hex_error"));
                    return;
                }
                commit();
                dialog.dismiss();
            }
        });
    }
}
