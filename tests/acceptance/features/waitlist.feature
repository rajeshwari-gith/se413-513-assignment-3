Feature: Waitlist for a full course
  Background:
    Given the students and courses in SPEC.md
    And S01, S02 and S03 are enrolled in SE499

  # US-4.1
  Scenario: A student joins the waitlist of a full course
    When S04 joins the SE499 waitlist
    Then they are told they are number 1 on the waitlist
    And S04 receives a message that they are number 1 on the SE499 waitlist
    And S04 is number 1 on the SE499 waitlist

  # US-4.3, example E1
  Scenario: A student who can no longer take the course is skipped
    Given S04 and S05 join the SE499 waitlist
    And S04 has enrolled in MTH201, HIS105, PHY230 and CHM110
    When S01 withdraws from SE499
    Then S04 receives a rejection for SE499 saying "credit limit exceeded"
    And S04 is on no waitlist
    And S05 is enrolled in SE499
    And S05 receives a confirmation for SE499 of $300.00
    And S05 is on no waitlist
    And SE499 has 3 of 3 seats taken

  # US-4.2, example E2
  Scenario: Everyone still waiting moves up when someone gets a seat
    Given S04, S05 and S06 join the SE499 waitlist
    When S01 withdraws from SE499
    Then S04 is enrolled in SE499
    And S05 is number 1 on the SE499 waitlist
    And S06 is number 2 on the SE499 waitlist
    When S07 joins the SE499 waitlist
    Then they are told they are number 3 on the waitlist
    And S07 receives a message that they are number 3 on the SE499 waitlist

  # US-4.4, example E3
  Scenario: A student who gets a seat from the waitlist is enrolled as normal
    Given S04 joins the SE499 waitlist
    When S01 withdraws from SE499
    Then S04 is enrolled in SE499
    And S04 receives a confirmation for SE499 of $300.00
    And S04 has 3 credits and a fee of $300.00
    And S04 is on no waitlist

  # US-4.5, example E4
  Scenario: A student cannot wait for a course with free seats
    When S01 tries to join the SE413 waitlist
    Then they are told "course has open seats"
    And S01 receives nothing
    And S01 is on no waitlist

  # US-4.5, example E5
  Scenario: A student cannot wait for a course they cannot take
    When S13 tries to join the SE499 waitlist
    Then they are told "prerequisite CIS350 not completed"
    And S13 receives a rejection for SE499 saying "prerequisite CIS350 not completed"
    And S13 is on no waitlist

  # US-4.3, example E6
  Scenario: A seat stays free when nobody is waiting
    When S01 withdraws from SE499
    Then SE499 has 2 of 3 seats taken
    And S02 and S03 are enrolled in SE499

  # US-4.6, example E7
  Scenario: A student who left the waitlist does not get the seat
    Given S04 and S05 join the SE499 waitlist
    And S04 has left the SE499 waitlist
    When S01 withdraws from SE499
    Then S05 is enrolled in SE499
    And S04 is not enrolled in SE499
    And S05 receives a confirmation for SE499 of $300.00
    And S04 is on no waitlist
