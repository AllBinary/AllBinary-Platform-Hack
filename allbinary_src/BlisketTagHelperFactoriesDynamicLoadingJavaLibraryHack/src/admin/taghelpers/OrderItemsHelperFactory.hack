// Generated Code Do Not Modify
namespace admin\taghelpers;

class OrderItemsHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_OrderItemsHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.OrderItemsHelper';
    public static dynamic $FACTORYNAME = 'OrderItemsHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_OrderItemsHelperFactory) {
            return;
        }
        self::$jci_OrderItemsHelperFactory = true;
    }

    public function initFields_OrderItemsHelperFactory(): this {
        return $this;
    }
    public function jinit_OrderItemsHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OrderItemsHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_OrderItemsHelperFactory(): void {
    \admin\taghelpers\OrderItemsHelperFactory::jclinit();
}

