// Generated Code Do Not Modify
namespace org\allbinary\business\user;

class UserData extends \java\lang\Object_ {
    public static bool $jci_UserData = false;
    public static int $MAXLEN = 250;
    public static dynamic $NAME = 'USER_NAME';
    public static dynamic $USERNAME = 'CUSTOMER_USER_NAME';
    public static dynamic $PASSWORD = 'CUSTOMER_PASSWORD';
    public static dynamic $PREFIXNAME = 'CUSTOMER_PREFIX_NAME';
    public static dynamic $FIRSTNAME = 'CUSTOMER_FIRST_NAME';
    public static dynamic $LASTNAME = 'CUSTOMER_LAST_NAME';
    public static dynamic $MIDDLENAME = 'CUSTOMER_MIDDLE_NAME';
    public static dynamic $SUFFIXNAME = 'CUSTOMER_SUFFIX_NAME';
    public static dynamic $COMPANY = 'CUSTOMER_COMPANY';
    public static dynamic $POSITIONATCOMPANY = 'CUSTOMER_POSITION_AT_COMPANY';
    public static dynamic $MAINEMAIL = 'CUSTOMER_MAIN_EMAIL';
    public static dynamic $SECONDARYEMAIL = 'CUSTOMER_SECONDARY_EMAIL';
    public static dynamic $HOMEPHONE = 'CUSTOMER_HOME_PHONE';
    public static dynamic $CELLPHONE = 'CUSTOMER_CELL_PHONE';
    public static dynamic $WORKPHONE = 'CUSTOMER_WORK_PHONE';
    public static dynamic $OTHERCONTACT = 'CUSTOMER_OTHER_CONTACT';
    public static dynamic $ELECTRONICDEVICE = 'CUSTOMER_ELECTRONIC_DEVICE';
    public static dynamic $FAX = 'CUSTOMER_FAX';
    public static dynamic $SECRET = 'CUSTOMER_SECRET';
    public static dynamic $PERMISSIONS = 'CUSTOMER_PERMISSIONS';
    public static dynamic $CONFIGURATION = 'CUSTOMER_CONFIGURATION';

    public static function jclinit(): void {
        if (self::$jci_UserData) {
            return;
        }
        self::$jci_UserData = true;
    }

    public function initFields_UserData(): this {
        return $this;
    }
    public function jinit_UserData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_UserData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_UserData(): void {
    \org\allbinary\business\user\UserData::jclinit();
}

