// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\shipping;

class ShippingMethodData extends \java\lang\Object_ {
    public static bool $jci_ShippingMethodData = false;
    public static dynamic $DESCRIPTION = 'SHIPPINGMETHOD_DESCRIPTION';
    public static dynamic $DEFAULT = 'SHIPPINGMETHOD_DEFAULT';
    public static dynamic $NAME = 'SHIPPINGMETHOD_NAME';
    public static dynamic $GROUP = 'SHIPPINGMETHOD_GROUP';
    public static dynamic $COST = 'SHIPPINGMETHOD_COST';

    public static function jclinit(): void {
        if (self::$jci_ShippingMethodData) {
            return;
        }
        self::$jci_ShippingMethodData = true;
    }

    public function initFields_ShippingMethodData(): this {
        return $this;
    }
    public function jinit_ShippingMethodData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ShippingMethodData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_ShippingMethodData(): void {
    \org\allbinary\business\user\commerce\shipping\ShippingMethodData::jclinit();
}

