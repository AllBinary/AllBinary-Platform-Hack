// Generated Code Do Not Modify
namespace admin\taghelpers;

class OrderItemsRequestHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_OrderItemsRequestHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.OrderItemsRequestHelper';
    public static dynamic $FACTORYNAME = 'OrderItemsRequestHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_OrderItemsRequestHelperFactory) {
            return;
        }
        self::$jci_OrderItemsRequestHelperFactory = true;
    }

    public function initFields_OrderItemsRequestHelperFactory(): this {
        return $this;
    }
    public function jinit_OrderItemsRequestHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OrderItemsRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_OrderItemsRequestHelperFactory(): void {
    \admin\taghelpers\OrderItemsRequestHelperFactory::jclinit();
}

