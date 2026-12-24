import unittest
from guessing_game import generate_target, check_guess

class TestGuessingGame(unittest.TestCase):
    
    def test_generate_target_range(self):
        """Test that the generated target is within the specified range."""
        for _ in range(100):
            target = generate_target(1, 10)
            self.assertTrue(1 <= target <= 10)

    def test_check_guess_low(self):
        """Test feedback for a guess that is too low."""
        self.assertEqual(check_guess(10, 20), "too low")

    def test_check_guess_high(self):
        """Test feedback for a guess that is too high."""
        self.assertEqual(check_guess(30, 20), "too high")

    def test_check_guess_correct(self):
        """Test feedback for a correct guess."""
        self.assertEqual(check_guess(20, 20), "correct")

if __name__ == "__main__":
    unittest.main()
