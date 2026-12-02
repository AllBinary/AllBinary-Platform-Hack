// Generated Code Do Not Modify
namespace org\allbinary\business\user\address;

class StreetAddressData extends \java\lang\Object_ {
    public static bool $jci_StreetAddressData = false;
    public static int $MAX = 255;
    public static int $MIN = 0;
    public static dynamic $FORM = 'FORM';
    public static dynamic $STATES = 'STATES';
    public static dynamic $NUMBEROFADDRESSES = 'STREETADDRESS_NUMBEROFADDRESSES';
    public static dynamic $ID = 'STREETADDRESS_ID';
    public static dynamic $DEFAULT = 'STREETADDRESS_DEFAULT_ADDRESS';
    public static dynamic $ADDRESS = 'STREETADDRESS_ADDRESS';
    public static dynamic $NAME = 'STREETADDRESS_NAME';
    public static dynamic $STREET = 'STREETADDRESS_STREET';
    public static dynamic $CITY = 'STREETADDRESS_CITY';
    public static dynamic $STATE = 'STREETADDRESS_STATE';
    public static dynamic $CODE = 'STREETADDRESS_CODE';
    public static dynamic $COUNTRY = 'STREETADDRESS_COUNTRY';

    public static function jclinit(): void {
        if (self::$jci_StreetAddressData) {
            return;
        }
        self::$jci_StreetAddressData = true;
    }

    public function initFields_StreetAddressData(): this {
        return $this;
    }
    public function jinit_StreetAddressData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_StreetAddressData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_StreetAddressData(): void {
    \org\allbinary\business\user\address\StreetAddressData::jclinit();
}

