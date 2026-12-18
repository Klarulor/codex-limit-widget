package ee.klarulor.allowance;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import android.widget.RemoteViews;

/** Draw background only; text and progress bars never inherit the background opacity. */
final class WidgetBackground {
    static final int CARD = 0x7f010000;
    private static final int BACKGROUND = 0x7f030004;
    private static final int[] LABELS = {0x7f030001, 0x7f03000d, 0x7f030007};
    private static final int[] DETAILS = {0x7f030003, 0x7f030005, 0x7f030009, 0x7f03000c};

    private WidgetBackground() {}

    private static float safeSize(float dp) {
        return Float.isNaN(dp) || dp <= 0 ? 120f : Math.min(dp, 640f);
    }

    static void paint(Context context, RemoteViews widget, int shape, float widthDp, float heightDp) {
        SharedPreferences p = Data.prefs(context);
        int opacity = BackgroundPalette.limit(p.getInt(BackgroundPalette.OPACITY, BackgroundPalette.DEFAULT_OPACITY));
        boolean custom = shape != 0 && opacity != 0 && p.contains(BackgroundPalette.COLOR);
        int theme = context.getColor(CARD);
        int color = custom ? p.getInt(BackgroundPalette.COLOR, theme) : theme;
        if (shape != 0) {
            Drawable drawable = context.getDrawable(shape).mutate();
            int alpha = BackgroundPalette.argb(color, opacity) >>> 24;
            if (custom) drawable.setTint(0xff000000 | color);
            drawable.setAlpha(alpha);
            float density = context.getResources().getDisplayMetrics().density;
            int width = Math.max(1, Math.round(safeSize(widthDp) * density));
            int height = Math.max(1, Math.round(safeSize(heightDp) * density));
            float scale = Math.min(1f, 144f / Math.max(width, height));
            int bw = Math.max(1, Math.round(width * scale));
            int bh = Math.max(1, Math.round(height * scale));
            Bitmap image = Bitmap.createBitmap(bw, bh, Bitmap.Config.ARGB_8888);
            image.setDensity(Bitmap.DENSITY_NONE);
            Canvas canvas = new Canvas(image);
            canvas.scale((float) bw / width, (float) bh / height);
            drawable.setBounds(0, 0, width, height);
            drawable.draw(canvas);
            widget.setImageViewBitmap(BACKGROUND, image);
        }

        // Always write ink colors: a launcher can reuse a previous tinted view.
        boolean light = BackgroundPalette.lightInk(color, opacity, theme);
        int ink = custom ? (light ? 0xfff8faff : 0xff131720) : context.getColor(0x7f010001);
        int secondary = custom ? ink : context.getColor(0x7f010003);
        int a = custom ? ink : context.getColor(0x7f010002);
        int b = custom ? ink : context.getColor(0x7f010005);
        for (int id : LABELS) widget.setTextColor(id, ink);
        for (int id : DETAILS) widget.setTextColor(id, secondary);
        widget.setTextColor(0x7f030002, a);
        widget.setTextColor(0x7f03000a, a);
        widget.setTextColor(0x7f030008, b);
    }
}
