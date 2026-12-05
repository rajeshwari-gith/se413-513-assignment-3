Feature: Enroll in a course
  Background:
    Given the students and courses in SPEC.md

  # US-1.1, US-1.2, example X1
  Scenario: A student with no credits enrolls
    When S01 enrolls in SE413
    Then they are enrolled with 3 credits and a fee of $300.00
    And S01 receives a confirmation for SE413 of $300.00
    And S01 has 3 credits and a fee of $300.00
    And S01 is enrolled in SE413

  # US-1.1, US-1.2, US-1.4, examples X2 and X4 (star)
  Scenario Outline: A student with more credits can still enroll
    Given <student> has enrolled in <load>
    When <student> enrolls in SE413
    Then they are enrolled with <credits> credits and a fee of $<fee>
    And <student> receives a confirmation for SE413 of $<fee>
    And <student> has <credits> credits and a fee of $<fee>
    And <student> is enrolled in SE413
    Examples:
      | student | load                              | credits | fee      |
      | S04     | MTH201, HIS105 and PHY230         | 15      | 1,425.00 |
      | S05     | MTH201, HIS105, PHY230 and ENG150 | 18      | 1,650.00 |

  # US-1.4, examples X5 (star) and X6
  Scenario Outline: A student over the credit limit is refused
    Given <student> has enrolled in <load>
    When <student> enrolls in <course>
    Then they are told "credit limit exceeded"
    And <student> receives a rejection for <course> saying "credit limit exceeded"
    And <student> has <credits> credits and a fee of $<fee>
    And <student> is not enrolled in <course>
    Examples:
      | student | load                              | course | credits | fee      |
      | S04     | MTH201, HIS105, PHY230 and CHM110 | ART101 | 16      | 1,500.00 |
      | S06     | MTH201, HIS105, PHY230 and ENG150 | CHM110 | 15      | 1,425.00 |

  # US-1.3, example X3
  Scenario: A student without the prerequisite is refused
    When S13 enrolls in SE413
    Then they are told "prerequisite CIS350 not completed"
    And S13 receives a rejection for SE413 saying "prerequisite CIS350 not completed"
    And S13 has 0 credits and a fee of $0.00

  # US-1.5, example X7
  Scenario: A full course refuses a student
    Given S01 is enrolled in ART101
    When S02 enrolls in ART101
    Then they are told "course is full"
    And S02 receives a rejection for ART101 saying "course is full"
    And S02 is not enrolled in ART101
    And ART101 has 1 of 1 seats taken

  # US-1.6, example X8
  Scenario: Enrolling twice changes nothing
    Given S01 is enrolled in SE413
    When S01 enrolls in SE413
    Then they are told "already enrolled"
    And S01 receives nothing
    And S01 has 3 credits and a fee of $300.00
    And SE413 has 1 of 30 seats taken
