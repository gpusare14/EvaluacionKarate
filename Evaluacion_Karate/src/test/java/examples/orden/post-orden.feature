Feature: Crear orden

  @CrearOrden
  Scenario: Se crea la orden con el status placed y completado
    Given url 'https://petstore.swagger.io/v2/store/order'
    And header Content-Type = 'application/json'
    * def shipDate = new Date().toISOString()

    And request
      """
      {
        "id": 8,
        "petId": 1020,
        "quantity": 2,
        "shipDate": "#(shipDate)",
        "status": "placed",
        "complete": true
      }
      """
    When method post
    Then status 200
    And print response
    * karate.set('idOrden', response.id)

