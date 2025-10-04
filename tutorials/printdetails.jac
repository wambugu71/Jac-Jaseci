obj PrintName{
    has name: string;
    def  set_name(name: string){
        self.name = name;
    }
    # Print the name
    def print_name() {
        print("Name: " + self.name);
    }
}

with entry{
   details  = PrintName('');
   details.set_name("Jac User");
   details.print_name();
  
}