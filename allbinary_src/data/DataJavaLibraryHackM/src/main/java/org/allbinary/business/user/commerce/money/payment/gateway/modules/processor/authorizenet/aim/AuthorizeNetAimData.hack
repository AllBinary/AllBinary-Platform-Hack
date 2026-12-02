// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\money\payment\gateway\modules\processor\authorizenet\aim;

class AuthorizeNetAimData extends \java\lang\Object_ {
    public static bool $jci_AuthorizeNetAimData = false;
    public static dynamic $X_DELIM_DATA = 'x_delim_data';
    public static dynamic $X_DELIM_CHAR = 'x_delim_char';
    public static dynamic $X_ENCAP_CHAR = 'x_encap_char';
    public static dynamic $X_AUTHENTICATION_INDICATOR = 'x_authentication_indicator';
    public static dynamic $X_CARDHOLDER_AUTHENTICATION_VALUE = 'x_cardholder_authentication_value';
    public static dynamic $X_DRIVERS_LICENSE_NUM = 'x_drivers_license_num';
    public static dynamic $X_DRIVERS_LICENSE_STATE = 'x_drivers_license_state';
    public static dynamic $X_DRIVERS_LICENSE_DOB = 'x_drivers_license_dob';

    public static function jclinit(): void {
        if (self::$jci_AuthorizeNetAimData) {
            return;
        }
        self::$jci_AuthorizeNetAimData = true;
    }

    public function initFields_AuthorizeNetAimData(): this {
        return $this;
    }
    public function jinit_AuthorizeNetAimData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AuthorizeNetAimData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_AuthorizeNetAimData(): void {
    \org\allbinary\business\user\commerce\money\payment\gateway\modules\processor\authorizenet\aim\AuthorizeNetAimData::jclinit();
}

