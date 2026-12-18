"""Structural checks for the checked-in Smali and Android resources.

These are not a One UI device test. Before release, also exercise the seven
refresh intervals and No background -> each shape with the widget on screen.
"""
import unittest
from pathlib import Path
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[1]
ANDROID = ROOT / "android"
SMALI = ANDROID / "smali/ee/klarulor/allowance"
NS = "{http://schemas.android.com/apk/res/android}"


class SettingsRegressions(unittest.TestCase):
    def test_scheduler_requests_network_with_required_permission(self):
        manifest = ET.parse(ANDROID / "AndroidManifest.xml").getroot()
        permissions = {x.attrib[NS + "name"] for x in manifest.findall("uses-permission")}
        self.assertIn("android.permission.ACCESS_NETWORK_STATE", permissions)
        job = (SMALI / "RefreshJob.smali").read_text()
        self.assertIn("->setRequiredNetworkType(I)", job)
        self.assertIn(".catch Ljava/lang/SecurityException; {:try_start_schedule", job)
        self.assertIn("->cancel(Landroid/content/Context;)V", job)

    def test_remoteviews_explicitly_restores_visibility(self):
        widget = (SMALI / "Widget.smali").read_text()
        render = widget.split(".method static render(", 1)[1].split(".end method", 1)[0]
        block = render.split("const v7, 0x7f030004", 1)[1].split(":goto_0\n", 1)[1]
        restore = block.split(".line 57", 1)[0]
        self.assertIn("const/4 v8, 0x0", restore)
        self.assertIn("invoke-virtual {v4, v7, v8}", restore)
        self.assertLess(restore.index("setViewVisibility"), restore.index("setImageViewResource"))
        for layout in sorted((ANDROID / "res/layout").glob("widget*.xml")):
            root = ET.parse(layout).getroot()
            self.assertTrue(any(x.attrib.get(NS+"id") in ("@id/background", "@+id/background")
                                for x in root.iter()), layout.name)

    def test_setup_order_and_localizations(self):
        s = (ROOT / "ui-src/ee/klarulor/allowance/SettingsUi.java").read_text()
        self.assertIn("getResourcePackageName(0x7f050023)", s)
        self.assertLess(s.index('step(guide, 1,'), s.index('step(guide, 2,'))
        self.assertLess(s.index('step(guide, 2,'), s.index('step(guide, 3,'))
        self.assertIn("SettingsUi;->apply", (SMALI / "Main.smali").read_text())
        self.assertIn("->signIn(", (SMALI / "Main.smali").read_text())
        reference = ET.parse(ANDROID / "res/values/ui.xml").getroot()
        expected = {e.attrib["name"] for e in reference}
        for locale in ("ru", "uk", "et", "fi"):
            root = ET.parse(ANDROID / f"res/values-{locale}/ui.xml").getroot()
            self.assertEqual(expected, {e.attrib["name"] for e in root})
            self.assertTrue(all((e.text or "").strip() for e in root))


    def test_compact_layouts_render_both_bars_and_preserve_order(self):
        for direction in ("horizontal", "vertical"):
            p = ANDROID / "res" / "layout" / f"widget_compact_{direction}.xml"
            root = ET.parse(p).getroot()
            body = root.find("LinearLayout")
            self.assertEqual(body.attrib[NS + "orientation"], direction)
            bars = [v.attrib[NS + "id"] for v in body.iter("ProgressBar")]
            self.assertEqual(bars, ["@id/abar", "@id/bbar"])
        code = (SMALI / "Widget.smali").read_text()
        self.assertIn("BarLayout;->choose", code)
        self.assertIn("or-int v5, v5, v13", code)
        ui = (ROOT / "ui-src/ee/klarulor/allowance/SettingsUi.java").read_text()
        self.assertIn("putInt(BarLayout.PREFERENCE, mode)", ui)
        self.assertIn("Widget.show(a);", ui)


    def test_widget_background_pass_preserves_invisible_shape_and_separate_ink(self):
        code = (SMALI / "Widget.smali").read_text()
        self.assertIn("WidgetBackground;->paint", code)
        s = (ROOT / "ui-src/ee/klarulor/allowance/WidgetBackground.java").read_text()
        self.assertIn("if (shape != 0)", s)
        self.assertIn("drawable.setAlpha(alpha)", s)
        self.assertIn("widget.setImageViewBitmap(BACKGROUND, image)", s)
        self.assertIn("widget.setTextColor", s)
        self.assertNotIn("setViewAlpha", s)


if __name__ == "__main__":
    unittest.main()
