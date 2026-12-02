// Generated Code Do Not Modify
namespace org\allbinary\business\user\address;

class BillingAddressData extends \java\lang\Object_ {
    public static bool $jci_BillingAddressData = false;
    public static int $MAX = 255;
    public static int $MIN = 0;
    public static dynamic $MULTIPLE = 'BILLINGADDRESSES';
    public static dynamic $STATES = 'BILLINGADDRESS_STATES';
    public static dynamic $SETTOSHIPPINGADDRESS = 'Set To Shipping Address';
    public static dynamic $SELECT = 'Select Billing Address';
    public static dynamic $SETTOSHIPPINGADDRESSNAME = 'SETTOSHIPPINGADDRESS';
    public static dynamic $BILLINGADDRESSES = 'BILLINGADDRESSES';
    public static dynamic $BILLINGADDRESS = 'BILLINGADDRESS';
    public static dynamic $ID = 'BILLINGADDRESS_ID';
    public static dynamic $ADDRESS = 'BILLINGADDRESS_ADDRESS';
    public static dynamic $NAME = 'BILLINGADDRESS_NAME';
    public static dynamic $STREET = 'BILLINGADDRESS_STREET';
    public static dynamic $CITY = 'BILLINGADDRESS_CITY';
    public static dynamic $STATE = 'BILLINGADDRESS_STATE';
    public static dynamic $CODE = 'BILLINGADDRESS_CODE';
    public static dynamic $COUNTRY = 'BILLINGADDRESS_COUNTRY';

    public static function jclinit(): void {
        if (self::$jci_BillingAddressData) {
            return;
        }
        self::$jci_BillingAddressData = true;
    }

    public function initFields_BillingAddressData(): this {
        return $this;
    }
    public function jinit_BillingAddressData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BillingAddressData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_BillingAddressData(): void {
    \org\allbinary\business\user\address\BillingAddressData::jclinit();
}

