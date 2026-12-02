// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\inventory\basket;

class BasketData extends \java\lang\Object_ {
    public static bool $jci_BasketData = false;
    public static dynamic $BASKET = 'BASKET';
    public static dynamic $NAME = 'NAME';
    public static dynamic $BASKETREVIEW = 'BASKET_REVIEW';
    public static dynamic $TOTALWEIGHT = 'BASKET_TOTALWEIGTH';
    public static dynamic $ITEMTOTAL = 'BASKET_ITEMTOTAL';
    public static dynamic $ITEMTOTALINBASKET = 'BASKET_ITEMTOTALINBASKET';
    public static dynamic $SUBTOTAL = 'BASKET_SUBTOTAL';
    public static dynamic $ISEMPTY = 'BASKET_ISEMPTY';
    public static dynamic $INSERT = 'BASKET_INSERT';
    public static dynamic $DELETE = 'BASKET_DELETE';
    public static dynamic $ADJUST = 'BASKET_ADJUST';

    public static function jclinit(): void {
        if (self::$jci_BasketData) {
            return;
        }
        self::$jci_BasketData = true;
    }

    public function initFields_BasketData(): this {
        return $this;
    }
    public function jinit_BasketData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasketData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasketData(): void {
    \org\allbinary\business\user\commerce\inventory\basket\BasketData::jclinit();
}

