import sys
from pathlib import Path
import unittest
sys.path.insert(0, str(Path(__file__).resolve().parent))
from domain import evaluate

class DomainTests(unittest.TestCase):
    def test_case_1(self):
        self.assertEqual(evaluate(10000, 10000), 'approved')

    def test_case_2(self):
        self.assertEqual(evaluate(10000, 9500), 'review')

    def test_invalid(self):
        with self.assertRaises(ValueError):
            evaluate(0, 100)

if __name__ == '__main__':
    unittest.main()
