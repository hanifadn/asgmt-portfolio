import random
import string

from robot.libraries.BuiltIn import BuiltIn


def enter_text_key_press(element, value):
    """Input text and submit with Enter (uses SeleniumLibrary in the active session)."""
    bi = BuiltIn()
    bi.run_keyword("Input Text", element, value)
    bi.run_keyword("Press Keys", element, "RETURN")


def get_element_text(locator):
    """Return visible text for a locator using the current SeleniumLibrary browser."""
    bi = BuiltIn()
    sl = bi.get_library_instance("SeleniumLibrary")
    return sl.get_text(locator)


def generate_username():
    username = "hanif" + "".join(random.choices(string.digits, k=3))
    return str(username)


def generate_password():
    password = "".join(random.choices(string.ascii_letters + string.digits, k=15))
    return str(password)
