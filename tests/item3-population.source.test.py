"""Source contracts only: never import or execute application code."""
from pathlib import Path
import unittest
ROOT = Path(__file__).resolve().parents[1]

class PopulationContract(unittest.TestCase):
    def test_roster_is_not_legacy_score_derived_expected(self):
        ui = (ROOT / 'app/_components/TermAnalysis.tsx').read_text()
        self.assertIn('roster_basis?:', ui)
        self.assertIn('a.roster_basis === "current_register"', ui)
        self.assertNotIn('a.expected', ui)
        for text in ('Roster:', 'Recorded:', 'Completed:', 'Roster unavailable', 'Coverage not verified'):
            self.assertIn(text, ui)
        self.assertIn('subjects.map(', ui)
        self.assertNotIn('subjects.slice(', ui)
        self.assertIn('Matching counts alone do not verify roster membership', ui)

if __name__ == '__main__':
    unittest.main()
