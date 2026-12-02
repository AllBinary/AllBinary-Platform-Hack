// Generated Code Do Not Modify
namespace org\allbinary\business\user\address;

class ShippingAddressData extends \java\lang\Object_ {
    public static bool $jci_ShippingAddressData = false;
    public static dynamic $SETTOBILLINGADDRESS = 'Set To Billing Address';
    public static dynamic $SELECT = 'Select Shipping Address';
    public static dynamic $SELECTNAME = 'SELECTSHIPPINGADDRESS';
    public static dynamic $MULTIPLE = 'SHIPPINGADDRESSES';
    public static dynamic $SHIPPINGADDRESSES = 'SHIPPINGADDRESSES';
    public static dynamic $SHIPPINGADDRESS = 'SHIPPINGADDRESS';
    public static dynamic $ID = 'SHIPPINGADDRESS_ID';
    public static dynamic $ADDRESS = 'SHIPPINGADDRESS_ADDRESS';
    public static dynamic $NAME = 'SHIPPINGADDRESS_NAME';
    public static dynamic $STREET = 'SHIPPINGADDRESS_STREET';
    public static dynamic $CITY = 'SHIPPINGADDRESS_CITY';
    public static dynamic $STATE = 'SHIPPINGADDRESS_STATE';
    public static dynamic $CODE = 'SHIPPINGADDRESS_CODE';
    public static dynamic $COUNTRY = 'SHIPPINGADDRESS_COUNTRY';
    public static dynamic $TAX = 'SHIPPINGADDRESS_TAX';

    public static function jclinit(): void {
        if (self::$jci_ShippingAddressData) {
            return;
        }
        self::$jci_ShippingAddressData = true;
    }

    public function initFields_ShippingAddressData(): this {
        return $this;
    }
    public function jinit_ShippingAddressData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ShippingAddressData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_ShippingAddressData(): void {
    \org\allbinary\business\user\address\ShippingAddressData::jclinit();
}

