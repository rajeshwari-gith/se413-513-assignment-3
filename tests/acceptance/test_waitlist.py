"""Runs features/waitlist.feature (US-4). E1 and E2 fail on purpose (Section 5(c))."""

import pytest
from pytest_bdd import scenario, scenarios

pytestmark = pytest.mark.acceptance


@pytest.mark.xfail(strict=True, reason="US-4.3 E1: the seat should skip a student who can't "
                   "take it and go to the next one, but the system only tries the first student")
@scenario("features/waitlist.feature", "A student who can no longer take the course is skipped")
def test_e1():
    pass


@pytest.mark.xfail(strict=True, reason="US-4.2 E2: waitlist positions should move up when "
                   "someone gets a seat, but the system keeps the number from when you joined")
@scenario("features/waitlist.feature", "Everyone still waiting moves up when someone gets a seat")
def test_e2():
    pass


scenarios("features/waitlist.feature")
