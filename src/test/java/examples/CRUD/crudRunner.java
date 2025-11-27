package examples.CRUD;


import com.intuit.karate.junit5.Karate;
    
public class crudRunner {

    @Karate.Test
    Karate testCRUD() {
        return Karate.run("crud").relativeTo(getClass());
    }
        
}
