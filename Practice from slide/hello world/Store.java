//import a scanner module to use to revidve user input
import java.util.Scanner;
public class Store {

//Read, store and print 120 students' scores

    public static void main(String[]args){
        Scanner input = new Scanner (System.in);
        int[] scores = new int[120];

        //read and store scores
        for (int i = 0;i<120; i++){
            System.out.println("Enter score for student: "+(i+1)+": ");
            scores[i] = input.nextInt();
        }
        
        //print score
        System.out.println("\n The scores of the 120 studetns are: ");
        for(int i = 0; i< 120; i++){
            System.out.println("Students "+(i+1)+": ");
        }
        input.close();


    }
}


