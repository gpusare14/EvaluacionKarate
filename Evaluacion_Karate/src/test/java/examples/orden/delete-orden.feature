Feature: Eliminar orden

  Scenario: precondiciones

  @eliminarOrden
  Scenario: Se elimina la orden por Id
    * call read('classpath:examples/orden/post-orden.feature@CrearOrden')
    * def idOrden = karate.get('idOrden')

    Given url 'https://petstore.swagger.io/v2/store/order/'+idOrden
    And header Content-Type = 'application/json'
    And header User-Agent = 'PostmanRuntime/7.45.0'
    When method delete
    Then status 200
    And print response
    And match response.code == 200

