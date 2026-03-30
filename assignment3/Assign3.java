import java.io.*;
import java.util.*;
import java.util.regex.*;

public class Assign3 {

    static Set<String> keywords = new HashSet<>(Arrays.asList(
            "int","float","char","double","if","else","while","for","return","printf","scanf","main"
    ));

    static Set<String> operators = new HashSet<>(Arrays.asList(
            "+","-","*","/","%","=","==","<",">","<=",">=","&&","||","!"
    ));

    static Set<String> punctuation = new HashSet<>(Arrays.asList(
            "(",")","{","}","[","]",";",",","#"
    ));

    public static void main(String[] args) {

        try {
            BufferedReader br = new BufferedReader(new FileReader("assign3_input.c"));
            String line;

            System.out.println("Token\t\tType\n");

            while((line = br.readLine()) != null) {

                StringTokenizer st = new StringTokenizer(line," +-*/%=<>(){}[];,#\"",true);

                while(st.hasMoreTokens()) {

                    String token = st.nextToken().trim();

                    if(token.isEmpty())
                        continue;

                    if(keywords.contains(token))
                        System.out.println(token + "\t\tKEYWORD");

                    else if(operators.contains(token))
                        System.out.println(token + "\t\tOPERATOR");

                    else if(punctuation.contains(token))
                        System.out.println(token + "\t\tPUNCTUATION");

                    else if(token.matches("[0-9]+(\\.[0-9]+)?"))
                        System.out.println(token + "\t\tNUMBER");

                    else if(token.matches("%[dcfs]"))
                        System.out.println(token + "\t\tFORMAT SPECIFIER");

                    else if(token.matches("[a-zA-Z_][a-zA-Z0-9_]*"))
                        System.out.println(token + "\t\tIDENTIFIER");

                    else
                        System.out.println(token + "\t\tUNKNOWN");
                }
                System.out.println();
            }

            br.close();

        } catch(Exception e) {
            System.out.println("Error reading file: " + e);
        }
    }
}