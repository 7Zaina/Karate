Feature: crud sans authentification
    Background:
      Given url 'http://infra.efi-academy.com:18000'
Scenario: e2e sans authentification
    # creation de l'employee
    When path 'employees'
    * def faker = Java.type('com.github.javafaker.Faker') //import de la librairie faker
    * def fakerObject = new faker()
    * def fn = fakerObject.name().firstName()
    * def ageGenerator = Java.type('examples.Tools.AgeGen')
    * def fage = ageGenerator.generateAge(18,65)
    # * def fage = fakerObject.number().numberBetween(18,65)
    * def empl = {}
    * empl.name = fn
    * empl.age = fage
    * print fn
    * print fage
    And request empl //on envoie la requete avec le body
    When method post 
    # Then status 200 

    * def empId = response.id //on recupere l'id de l'employe cree
    When path "employees" , empId
    When method get
    Then status 200

    #modification de l'employee
    When path "employees" , empId
    * def updatedEmp = {}
    And updatedEmp.name = fn
    And updatedEmp.age = fakerObject.number().numberBetween(18,65)
    * print updatedEmp.name
    * print updatedEmp.age
    And request updatedEmp
    When method put
    Then status 200
    
    #verification de la modification
    When path "employees" , empId
    When method get
    Then status 200
    #suppression de l'employee
    When path "employees" , empId
    When method delete
    Then status 200
    #verification de la suppression
    When path "employees" , empId
    When method get
    Then status 200