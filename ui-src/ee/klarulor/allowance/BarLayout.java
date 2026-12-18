package ee.klarulor.allowance;

/** Selects a RemoteViews template without changing the order of the usage windows. */
final class BarLayout {
    static final String PREFERENCE = "bar_layout";
    static final int AUTO = 0, SIDE_BY_SIDE = 1, STACKED = 2;

    private BarLayout() {}

    static int choose(int mode, float width, float height, int auto) {
        if (mode == SIDE_BY_SIDE) {
            return width >= 180f && height >= 120f ? 4 : 6;
        }
        if (mode == STACKED) {
            if (!(height >= 55f)) return 7;
            if (height < 104f) return 1;
            if (!(width >= 155f)) return 2;
            return height >= 184f ? 5 : 3;
        }
        return auto;
    }
}
