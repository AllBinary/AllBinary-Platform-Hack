// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\shipping;

class ShippingMethodsData extends \java\lang\Object_ {
    public static bool $jci_ShippingMethodsData = false;
    public static dynamic $SHIPPINGMETHODSORDERSUMMARIES = 'SHIPPINGMETHODS_ORDERSUMMARIES';
    public static dynamic $SHIPPINGMETHODORDERSUMMARY = 'SHIPPINGMETHOD_ORDERSUMMARY';
    public static dynamic $SHIPPINGMETHODS = 'SHIPPINGMETHODS';
    public static dynamic $NAME = 'SHIPPINGMETHODS_NAME';
    public static dynamic $SHIPPINGCOST = 'SHIPPINGMETHOD_SHIPPINGCOST';
    public static dynamic $TAXRATE = 'SHIPPINGMETHOD_TAXRATE';
    public static dynamic $SUBTOTAL = 'SHIPPINGMETHOD_SUBTOTAL';
    public static dynamic $TAX = 'SHIPPINGMETHOD_TAX';
    public static dynamic $TOTAL = 'SHIPPINGMETHOD_TOTAL';

    public static function jclinit(): void {
        if (self::$jci_ShippingMethodsData) {
            return;
        }
        self::$jci_ShippingMethodsData = true;
    }

    public function initFields_ShippingMethodsData(): this {
        return $this;
    }

    public function jinit_ShippingMethodsData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ShippingMethodsData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_ShippingMethodsData(): void {
    \org\allbinary\business\user\commerce\shipping\ShippingMethodsData::jclinit();
}

