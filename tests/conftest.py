"""What BookStack needs to start."""

import pytest
from pytest_homeassistant_app import Supervisor


@pytest.fixture(autouse=True)
async def mysql(supervisor: Supervisor) -> None:
    """It keeps its data in the database of the MariaDB app."""
    await supervisor.start_service("mysql")
