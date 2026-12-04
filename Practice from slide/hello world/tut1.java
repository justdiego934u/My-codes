import java.util.Scanner;
public class tut1 {
    public static void main(String[] args){
        Scanner input = new Scanner(System.in);
        int account_balance;
        double interest_rate;

        System.out.println("What is your account balance: ");
        account_balance = input.nextInt();
        System.out.println("WHat is your interesta rate: ");
        interest_rate = input.nextDouble()/ 100;

        double year1 = account_balance + (account_balance * interest_rate);
        double year2 = year1 + (year1*interest_rate);

        System.out.println("Balance after one year: "+year1);
        System.out.println("Balance after two years: "+year2);

        

    }
}
