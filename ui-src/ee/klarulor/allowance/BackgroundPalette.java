package ee.klarulor.allowance;

import java.util.Locale;

final class BackgroundPalette {
    static final int DEFAULT_OPACITY = 90;
    static final String OPACITY = "widget_bg_opacity";
    static final String COLOR = "widget_bg_color";

    private BackgroundPalette() {}

    static int limit(int opacity) { return Math.min(100, Math.max(0, opacity)); }

    static int argb(int color, int opacity) {
        return (Math.round(limit(opacity) * 255f / 100f) << 24) | (color & 0x00ffffff);
    }

    static String hex(int color) {
        return String.format(Locale.ROOT, "#%06X", color & 0x00ffffff);
    }

    static Integer parse(String input) {
        String s = input.trim();
        if (s.startsWith("#")) s = s.substring(1);
        if (!s.matches("[0-9A-Fa-f]{6}")) return null;
        return 0xff000000 | Integer.parseInt(s, 16);
    }

    private static double channel(double n) {
        n /= 255.0;
        return n <= 0.04045 ? n / 12.92 : Math.pow((n + 0.055) / 1.055, 2.4);
    }

    static boolean lightInk(int rgb, int opacity, int backdrop) {
        double a = limit(opacity) / 100.0;
        double r = (rgb >> 16 & 255) * a + (backdrop >> 16 & 255) * (1 - a);
        double g = (rgb >> 8 & 255) * a + (backdrop >> 8 & 255) * (1 - a);
        double b = (rgb & 255) * a + (backdrop & 255) * (1 - a);
        return (0.2126 * channel(r) + 0.7152 * channel(g) + 0.0722 * channel(b)) < 0.179;
    }
}
