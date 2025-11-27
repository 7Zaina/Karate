package examples;

import com.intuit.karate.Results;
import com.intuit.karate.Runner;
import static org.junit.jupiter.api.Assertions.*;
import org.junit.jupiter.api.Test;

class ExamplesTest {

    @Test
    void testParallel() { 
        Results results = Runner.path("classpath:examples")
                //.outputCucumberJson(true)
                .parallel(5); //
        assertEquals(0, results.getFailCount(), results.getErrorMessages()); 
        //si le nombre d'erreurs est different de 0, on affiche les messages d'erreurs
    }

}
