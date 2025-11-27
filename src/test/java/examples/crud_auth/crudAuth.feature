Feature:
Background:
  Given url 'http://infra.efi-academy.com:18001'
@rec 

Scenario:
    Given path 'register'
    
    # * def gcc = Java.type('examples.Tools.GenCrident')
    # * def gco = new gcc()
    * def gco = Java.type('examples.Tools.GenCrident')
    * def user_name = gco.generateUsername("userZa")
    * def pwd = gco.generatePassword()
    When request
    """
    {
      "username": "#(user_name)",
      "password1": "#(pwd)",
      "password2": "#(pwd)"
    }
    """
    When method post
    Then status 200

    Given path 'login'
    When request
    """
    {
      "username": user_name,
      "password": pwd
    }
    """
    When method post
    * def tokentype = response.token_type
    * def accesstoken = response.access_token
    Given path 'employees'
    * def AgeGenerator = Java.type('examples.Tools.AgeGen')
    * def emp_age = AgeGenerator.generateAge(18,65)
    * def emp_name = gco.generateUsername("empZa")
    * def emp = {}
    * emp.name = emp_name
    * emp.age = emp_age
    Given header Authorization = tokentype + ' ' + accesstoken
    And request emp
    When method post
    Then status 200
    * def empId = response.id
