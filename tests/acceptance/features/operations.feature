Feature: Running the registration system (operations team)
  Background:
    Given the students and courses in SPEC.md

  # OAT-1
  Scenario: A load balancer checks health without a password
    When a load balancer checks the system's health without credentials
    Then the system reports that it is healthy

  # OAT-2
  Scenario: A restart keeps every enrollment and waitlist place
    Given S01, S02 and S03 are enrolled in SE499
    And S04 joins the SE499 waitlist
    When the system is restarted
    Then S01, S02 and S03 are enrolled in SE499
    And S04 is number 1 on the SE499 waitlist
