// Generated Code Do Not Modify
namespace admin\taghelpers;

class OrderHistoryRequestHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_OrderHistoryRequestHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.OrderHistoryRequestHelper';
    public static dynamic $FACTORYNAME = 'OrderHistoryRequestHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_OrderHistoryRequestHelperFactory) {
            return;
        }
        self::$jci_OrderHistoryRequestHelperFactory = true;
    }

    public function initFields_OrderHistoryRequestHelperFactory(): this {
        return $this;
    }
    public function jinit_OrderHistoryRequestHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OrderHistoryRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_OrderHistoryRequestHelperFactory(): void {
    \admin\taghelpers\OrderHistoryRequestHelperFactory::jclinit();
}

