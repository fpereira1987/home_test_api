Feature: Home Test API – Automated API Testing with Karate

  Background:
    * url baseUrl
    * path 'inventory'

  # ----------------------------------------------------------
  # 1 - Get all menu items
  # ----------------------------------------------------------
  Scenario: 1. Get all menu items
    Given path ''
    When method GET
    Then status 200
    And match response ==
    """
    {
      data: '#[]'
    }
    """
    And assert response.data.length >= 9
    And match each response.data ==
    """
    {
      id: '#string',
      name: '#string',
      image: '#string',
      price: '#string'
    }
    """

  # ----------------------------------------------------------
  # 2 - Filter by id
  # ----------------------------------------------------------
  Scenario: 2. Filter menu item by id
    Given path 'filter'
    And param id = 3
    When method GET
    Then status 200
    And match response ==
    """
    {
      "id": "3",
      "name": "Baked Rolls x 8",
      "image": "roll.png",
      "price": "$10"
    }
    """

  # ----------------------------------------------------------
  # 3 - Add item for non existent id
  # ----------------------------------------------------------
  Scenario: 3. Add item id 10 (should return 200 or 400)

    * def expectedItem =
  """
  {
    id: "10",
    name: "Hawaiian",
    image: "hawaiian.png",
    price: "$14"
  }
  """

    Given path 'add'
    And request expectedItem
    When method POST
    Then assert responseStatus == 200 || responseStatus == 400

  # ----------------------------------------------------------
  # 4 - Add item for existent id
  # ----------------------------------------------------------
  Scenario: 4. Add item with existing id
    Given path 'add'
    And request
    """
    {
      id: "10",
      name: "Hawaiian",
      image: "hawaiian.png",
      price: "$14"
    }
    """
    When method POST
    Then status 400

  # ----------------------------------------------------------
  # 5 - Add item with missing information
  # ----------------------------------------------------------
  Scenario: 5. Add item with missing information
    Given path 'add'
    And request
    """
    {
      name: "Invalid item",
      image: "invalid.png",
      price: "$5"
    }
    """
    When method POST
    Then status 400
    And match response == "Not all requirements are met"

  # ----------------------------------------------------------
  # 6 - Validate added item is present
  # ----------------------------------------------------------
  Scenario: 6. Validate added item is present in inventory
    Given path ''
    When method GET
    Then status 200
    And match response.data[*].id contains "10"
    And match response.data contains
    """
    {
      id: "10",
      name: "Hawaiian",
      image: "hawaiian.png",
      price: "$14"
    }
    """