package examples.Tools;
import com.github.javafaker.Faker;

public class AgeGen {
    public static int generateAge(int min, int max) {
        Faker faker = new Faker();
        return faker.number().numberBetween(min, max);
    }
}