package ee.klarulor.allowance;

public final class BarLayoutCheck {
    public static void main(String[] args) {
        int cases = 0;
        for (int w = 30; w <= 720; w += 5) {
            for (int h = 30; h <= 480; h += 5) {
                for (int auto = 0; auto <= 5; auto++) {
                    if (BarLayout.choose(0,w,h,auto)!=auto || BarLayout.choose(-1,w,h,auto)!=auto)
                        throw new AssertionError("auto " + w + " " + h);
                    cases += 2;
                }
                int horizontal = BarLayout.choose(1,w,h,2);
                int vertical = BarLayout.choose(2,w,h,4);
                if (horizontal != 4 && horizontal != 6)
                    throw new AssertionError("horizontal " + w + " " + h);
                if (vertical != 1 && vertical != 2 && vertical != 3 && vertical != 5 && vertical != 7)
                    throw new AssertionError("vertical " + w + " " + h);
                if (h < 55 && vertical != 7) throw new AssertionError("tiny stacked");
                if (w >= 180 && h >= 120 && horizontal != 4)
                    throw new AssertionError("full side by side");
                cases += 4;
            }
        }
        if (BarLayout.choose(2, 0f, Float.NaN, 4) != 7) throw new AssertionError("unknown dimensions");
        System.out.println(cases + " layout cases passed.");
    }
}
