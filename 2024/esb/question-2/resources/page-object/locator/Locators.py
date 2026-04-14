#LogIn Page
LOGIN_USER_INPUT = "xpath://input[@name='username']"
LOGIN_PASSWORD_INPUT = "xpath://input[@name='password']"
LOGIN_BUTTON = "xpath://button[@type='submit']"

#Home Page
USER_IMAGE = "xpath://img[@alt='profile picture']"
LOGOUT_BUTTON = "xpath://a[text()='Logout']"
USERNAME_TEXT = "xpath://p[@class='oxd-userdropdown-name']"
LEAVE_MENU = "xpath://span[text()='Leave']"
ADMIN_MENU = "xpath://span[text()='Admin']"
MY_INFO_MENU = "xpath://span[text()='My Info']"

#Leave Page
ENTITLEMENTS_MENU = "xpath://span[text()='Entitlements ']"
ADD_ENTITLEMENTS_MENU = "xpath://a[text()='Add Entitlements']"

#Add Leave Entitlement Page
EMPLOYEE_NAME = "xpath://input[@placeholder='Type for hints...']"
SELECT_EMPLOYEE = "xpath://div[@role='listbox']"
LEAVE_TYPE = "xpath://div[@class='oxd-grid-item oxd-grid-item--gutters']/descendant::div[@class='oxd-select-text oxd-select-text--active']"
ENTITLEMENT_VALUE = "xpath://div[@class='oxd-input-group oxd-input-field-bottom-space']/descendant::input[@class='oxd-input oxd-input--active']"
SAVE_BUTTON = "xpath://button[@type='submit']"

#viewSystemUsers Page
JOB_MENU = "xpath://span[text()='Job ']"
JOB_TITLES_MENU = "xpath://a[text()='Job Titles']"

#viewJobTitleList Page
ADD_BUTTON = "xpath://i[@class='oxd-icon bi-plus oxd-button-icon']"

#saveJobTitle Page
JOB_TITLE = "xpath://div[@class='oxd-input-group oxd-input-field-bottom-space']/descendant::input[@class='oxd-input oxd-input--active']"

#Personal Detail Page
FIRST_NAME = "xpath://input[@name='firstName']"
SAVE_PERSONAL_DETAIL_BUTTON = "(//button[@type='submit'])[1]"

# Contact Detail (My Info — Work Email in Contact Details section)
WORK_EMAIL_INPUT = "xpath://label[normalize-space()='Work Email']/following::input[contains(@class,'oxd-input')][1]"
SAVE_CONTACT_DETAILS_BUTTON = "xpath://h6[contains(.,'Contact Details')]/ancestor::div[contains(@class,'orangehrm-card')]//button[@type='submit']"

# Leave > Apply (employee apply leave)
APPLY_LEAVE_LINK = "xpath://aside//a[normalize-space()='Apply']"
MY_LEAVE_LINK = "xpath://aside//a[normalize-space()='My Leave']"
LEAVE_TYPE_SELECT_TRIGGER = "xpath://label[contains(.,'Leave Type')]/following::div[contains(@class,'oxd-select-text')][1]"
LEAVE_TYPE_FIRST_OPTION = "xpath:(//div[@role='listbox']//div[@role='option'])[1]"
FROM_DATE_APPLY = "xpath:(//input[contains(@class,'oxd-input') and @placeholder='yyyy-dd-mm'])[1]"
TO_DATE_APPLY = "xpath:(//input[contains(@class,'oxd-input') and @placeholder='yyyy-dd-mm'])[2]"
APPLY_LEAVE_FORM_SUBMIT = "xpath://div[contains(@class,'orangehrm-card-container')]//button[@type='submit' and normalize-space()='Apply']"

# My Leave — cancel pending request (first row)
MY_LEAVE_CANCEL_BUTTON = "xpath:(//div[contains(@class,'oxd-table-body')]//button[contains(@class,'oxd-icon-button')])[1]"
LEAVE_CANCEL_CONFIRM_BUTTON = "xpath://div[@role='dialog']//button[normalize-space()='Yes, Cancel']"