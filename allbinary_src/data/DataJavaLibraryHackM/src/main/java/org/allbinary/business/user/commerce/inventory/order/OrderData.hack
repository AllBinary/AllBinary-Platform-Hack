// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\inventory\order;

class OrderData extends \java\lang\Object_ {
    public static bool $jci_OrderData = false;
    public static dynamic $ORDERS = 'ORDERS';
    public static dynamic $ORDER = 'ORDER';
    public static dynamic $ID = 'ORDER_ID';
    public static dynamic $CUSTOMERCOMMENT = 'ORDER_CUSTOMER_COMMENT';
    public static dynamic $CUSTOMERCANCELCOMMENT = 'ORDER_CUSTOMER_CANCEL_COMMENT';
    public static dynamic $STORECOMMENT = 'ORDER_STORE_COMMENT';
    public static dynamic $STORECANCELCOMMENT = 'ORDER_STORE_CANCEL_COMMENT';

    public static function jclinit(): void {
        if (self::$jci_OrderData) {
            return;
        }
        self::$jci_OrderData = true;
    }

    public function initFields_OrderData(): this {
        return $this;
    }

    public function jinit_OrderData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OrderData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_OrderData(): void {
    \org\allbinary\business\user\commerce\inventory\order\OrderData::jclinit();
}

