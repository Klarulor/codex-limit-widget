"""Cross-check the profile boundaries wired into the assembled Android sources."""
import re
import unittest
from pathlib import Path
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[1]
ANDROID = ROOT / "android"
JAVA = ROOT / "ui-src/ee/klarulor/allowance"
SMALI = ANDROID / "smali/ee/klarulor/allowance"
NS = "{http://schemas.android.com/apk/res/android}"


class MultiProfileWiring(unittest.TestCase):
    def test_auth_home_and_usage_storage_are_profile_scoped(self):
        profiles = (JAVA / "Profiles.java").read_text()
        self.assertIn('DEFAULT.equals(id) ? "limits" : "codex_source_" + id', profiles)
        self.assertIn('new File(new File(app(c).getFilesDir(), "codex-profiles"), id)', profiles)
        self.assertIn('if (!validId(id) || !allowed(c))', profiles)
        self.assertIn('if (allowed(c)) sourcePrefs(c).edit().putString("snapshot", data)', profiles)
        self.assertIn('NOFOLLOW_LINKS', profiles)
        runtime = (SMALI / "LocalCodex.smali").read_text()
        self.assertIn('Profiles;->codexRoot', runtime)
        self.assertIn('const-string v4, "CODEX_HOME"', runtime)
        self.assertIn('Profiles;->scopedApp', (SMALI / "Main.smali").read_text())
        data = (SMALI / "Data.smali").read_text()
        self.assertIn('Profiles;->sourcePrefs', data)
        self.assertIn('Profiles;->saveSnapshot', data)

    def test_per_widget_routing_stable_ids_and_no_implicit_pin_fallback(self):
        profiles = (JAVA / "Profiles.java").read_text()
        self.assertIn('return names.containsKey(id) ? id : NONE', profiles)
        self.assertIn('return ownsWidget(c, id) ? forWidget(app(c), id)', profiles)
        self.assertIn('codexlimitwidget://refresh/', profiles)
        self.assertIn('codexlimitwidget://next/', profiles)
        widget = (SMALI / "Widget.smali").read_text()
        self.assertIn('Profiles;->forWidget', widget)
        self.assertIn('Data;->load', widget)
        self.assertIn('Profiles;->forRefresh', widget)
        self.assertIn('Profiles;->removeWidgets', widget)

    def test_comparison_builds_each_window_separately(self):
        comparison = (JAVA / "ComparisonWidget.java").read_text()
        self.assertIn('Data.load(Profiles.forProfile(c, id))', comparison)
        first = comparison.index('Profiles.label(loc, "five_hours"), ink')
        second = comparison.index('Profiles.label(loc, "week"), ink')
        self.assertLess(first, second)
        self.assertIn('weekly ? 10080 : 300', comparison)
        self.assertIn('widget.setRemoteAdapter(LIST, b.build())', comparison)
        self.assertIn('GROUP_GREEN, item(pkg, sample, false, true', comparison)
        self.assertIn('GROUP_PURPLE, item(pkg, sample, true, true', comparison)
        for kind in ("row", "segment"):
            for name, drawable in [("green","shortbar"),("purple","longbar")]:
                r = ET.parse(ANDROID / "res" / "layout" / f"compare_{kind}_{name}.xml").getroot()
                bar = r.find("ProgressBar")
                self.assertEqual(bar.attrib[NS + "progressDrawable"], "@drawable/" + drawable)

    def test_background_refresh_can_do_all_selected_accounts(self):
        profiles = (JAVA / "Profiles.java").read_text()
        self.assertIn('ids.addAll(comparisonIds(c, widget))', profiles)
        self.assertIn('only == 0 ? visible(c) : comparisonIds(c, only)', profiles)
        self.assertIn('RefreshJob.refresh(s)', profiles)
        job = (SMALI / "RefreshJob.smali").read_text()
        self.assertIn('Profiles;->refreshForJob', job)
        self.assertIn('Profiles;->anySource', job)
        self.assertNotIn('MAX_PROFILES', profiles)


if __name__ == "__main__":
    unittest.main()
