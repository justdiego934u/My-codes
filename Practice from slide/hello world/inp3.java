import java.util.Scanner;

public class inp3 {
    public void main(String[] args){
        Scanner input = new Scanner(System.in);
        System.out.print("What is your name?: ");
        String name = input.nextLine();

        System.out.printf("How are you, "+name);
        System.out.printf("HOw old are you?: "+name);
        int age = input.nextInt();

        System.out.printf("Oh cool youre "+age+" "+name);
        
        input.close();


    }
}
