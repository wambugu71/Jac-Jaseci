import random;
# sample  rock paper scissors game, where user plays against computer.
glob choices: list[str] = ["rock", "paper", "scissors"];
glob win_conditions: dict[str, str] = {
    "rock": "scissors",
    "scissors": "paper",
    "paper": "rock"
};
obj Game {
    def play(user_choice: str) {
        if (user_choice not in choices) {
            print("Invalid choice! Please choose rock, paper, or scissors.");
            return;
        }
        computer_choice = self.get_computer_choice();
        print("Computer chose: " + computer_choice);
        result = self.determine_winner(user_choice, computer_choice);
        print(result);
    }
    def get_computer_choice() {
        return choices[random.randint(0, 2)];
    }
    
    def determine_winner(user_choice: str, computer_choice: str) {
        if (user_choice == computer_choice) {
            return "It's a tie!";
        } elif (win_conditions[user_choice] == computer_choice) {
            return "You win!";
        } else {
            return "Computer wins!";
        }
    }
}

with entry {
    game = Game();
    user_input = "";
    while (user_input != "exit") {
        print("Enter rock, paper, or scissors (or type 'exit' to quit): ");
        user_input = input().strip().lower();
        if (user_input == "exit") {
            print("Thanks for playing!");
            break;
        }
        game.play(user_input);
    }
}