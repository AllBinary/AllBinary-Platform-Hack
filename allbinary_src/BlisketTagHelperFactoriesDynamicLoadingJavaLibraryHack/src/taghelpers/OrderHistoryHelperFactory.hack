// Generated Code Do Not Modify
namespace taghelpers;

class OrderHistoryHelperFactory extends \java\lang\Object_ {
    public static bool $jci_OrderHistoryHelperFactory = false;
    public static dynamic $CLASSNAME = 'taghelpers.OrderHistoryHelper';
    public static dynamic $FACTORYNAME = 'taghelpers.OrderHistoryHelperFactory';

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
    public static function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_OrderHistoryHelperFactory(): void {
    \taghelpers\OrderHistoryHelperFactory::jclinit();
}

