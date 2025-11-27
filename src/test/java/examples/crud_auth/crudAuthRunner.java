package examples.crud_auth;
import com.intuit.karate.junit5.Karate;


public class crudAuthRunner {
    @Karate.Test
    Karate testCRUD_AUTH() {
        return Karate.run("crudAuth").relativeTo(getClass());
    }
}
