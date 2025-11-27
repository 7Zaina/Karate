package examples.Tools;

import com.github.javafaker.Faker;

public class GenCrident {
    public static String generatePassword() {
        Faker faker = new Faker();
        return faker.internet().password();
    }

    public static String generateUsername(String ln) {
        Faker faker = new Faker();
        return faker.name().firstName()+" "+ln;
    }
}
