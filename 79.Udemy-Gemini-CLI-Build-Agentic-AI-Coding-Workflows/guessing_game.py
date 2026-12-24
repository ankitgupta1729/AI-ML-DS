import random

def generate_target(min_val=1, max_val=100):
    """Generates a random integer between min_val and max_val (inclusive)."""
    return random.randint(min_val, max_val)

def check_guess(guess, target):
    """Compares the guess with the target and returns a string feedback."""
    if guess < target:
        return "too low"
    elif guess > target:
        return "too high"
    else:
        return "correct"

def play_game():
    """Main game loop."""
    print("Welcome to the Number Guessing Game!")
    target = generate_target()
    attempts = 0
    
    while True:
        try:
            user_input = input("Guess a number between 1 and 100: ")
            guess = int(user_input)
            attempts += 1
            
            result = check_guess(guess, target)
            
            if result == "correct":
                print(f"Congratulations! You guessed it in {attempts} attempts.")
                break
            else:
                print(f"Your guess is {result}. Try again.")
        except ValueError:
            print("Please enter a valid integer.")

if __name__ == "__main__":
    play_game()
