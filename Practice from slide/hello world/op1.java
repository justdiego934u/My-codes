public class op1 {
    public void main (String[] args){
        int number1 = 12;
        int number2 = 13;
        //addition
        System.out.println(number1+number2);

        //remainder
        System.out.println(number1 % number2);

        //subtraction
        System.out.println(number1-number2);

        System.out.println(number1 == number2);
        System.out.println(number1 != number2);
        System.out.println(number1>number2);
        System.out.println(number1>=number2);
        int age = 25;
        System.out.println(age>=18 && age<=40);
        System.out.println(age<0 && age >1);
        
        boolean isStudent = false;
        boolean isLibraryMember = true;
        
        System.out.println(isStudent || isLibraryMember);
        System.out.println(!isStudent && isLibraryMember);
        System.out.println(isStudent && !isLibraryMember);

        //increment
        //decement
        int score = 0;
        int turns = 10;
        score +=1;
        score ++;
        turns--;
        System.out.println(score );
        System.out.println(turns);

        int number = 55;
        number++;
        System.out.println(number++);
        System.out.println(number);



    }
}
