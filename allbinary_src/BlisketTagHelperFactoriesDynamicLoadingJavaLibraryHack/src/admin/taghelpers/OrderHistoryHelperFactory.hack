// Generated Code Do Not Modify
namespace admin\taghelpers;

class OrderHistoryHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_OrderHistoryHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.OrderHistoryHelper';
    public static dynamic $FACTORYNAME = 'OrderHistoryHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_OrderHistoryHelperFactory) {
            return;
        }
        self::$jci_OrderHistoryHelperFactory = true;
    }

    public function initFields_OrderHistoryHelperFactory(): this {
        return $this;
    }
    public function jinit_OrderHistoryHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OrderHistoryHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_OrderHistoryHelperFactory(): void {
    \admin\taghelpers\OrderHistoryHelperFactory::jclinit();
}

