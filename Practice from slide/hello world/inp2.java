import java.util.Scanner;
public class inp2 {
    public void main(String[] args){
        Scanner input = new Scanner(System.in);
        System.out.print("What is the name:");
        String name = input.nextLine();
        //output

        System.out.println(name);
        input.close();

    }
}
