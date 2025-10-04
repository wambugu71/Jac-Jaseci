node GreetingNode {
    has greeting: str = "Hello, World!";
    
    can display {
        print(self.greeting);
    }
}

with entry {
    node_instance = spawn GreetingNode();
    node_instance.display();
}
