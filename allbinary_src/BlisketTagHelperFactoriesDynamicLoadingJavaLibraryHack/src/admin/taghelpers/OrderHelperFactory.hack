// Generated Code Do Not Modify
namespace admin\taghelpers;

class OrderHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_OrderHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.OrderHelper';
    public static dynamic $FACTORYNAME = 'OrderHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_OrderHelperFactory) {
            return;
        }
        self::$jci_OrderHelperFactory = true;
    }

    public function initFields_OrderHelperFactory(): this {
        return $this;
    }
    public function jinit_OrderHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OrderHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_OrderHelperFactory(): void {
    \admin\taghelpers\OrderHelperFactory::jclinit();
}

