package ee.klarulor.allowance;

public final class BackgroundPaletteCheck {
    public static void main(String[] args) {
        if (BackgroundPalette.argb(0x00123456, 90) != 0xe6123456)
            throw new AssertionError("default alpha");
        if (BackgroundPalette.argb(0x00123456, 200) != 0xff123456)
            throw new AssertionError("max alpha");
        if (BackgroundPalette.argb(0x00123456, -1) != 0x00123456)
            throw new AssertionError("min alpha");
        if (BackgroundPalette.parse(" 42aB8c ") != 0xff42ab8c || BackgroundPalette.parse("#12xx45") != null
                || BackgroundPalette.parse("#aaccddff") != null || BackgroundPalette.parse("#123") != null)
            throw new AssertionError("HEX input");
        if (!BackgroundPalette.hex(0x81872da4).equals("#872DA4"))
            throw new AssertionError("hex output");
        if (!BackgroundPalette.lightInk(0xff001122, 100, -1) ||
            BackgroundPalette.lightInk(0xffe6f4ff, 100, 0xff000000) ||
            BackgroundPalette.lightInk(0xff000000, 0, -1))
            throw new AssertionError("contrast");
        System.out.println("Background checks passed.");
    }
}
