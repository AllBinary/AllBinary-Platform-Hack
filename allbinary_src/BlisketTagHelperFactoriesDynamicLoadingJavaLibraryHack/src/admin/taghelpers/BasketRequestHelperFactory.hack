// Generated Code Do Not Modify
namespace admin\taghelpers;

class BasketRequestHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_BasketRequestHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.BasketRequestHelper';
    public static dynamic $FACTORYNAME = 'BasketRequestHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_BasketRequestHelperFactory) {
            return;
        }
        self::$jci_BasketRequestHelperFactory = true;
    }

    public function initFields_BasketRequestHelperFactory(): this {
        return $this;
    }
    public function jinit_BasketRequestHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasketRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_BasketRequestHelperFactory(): void {
    \admin\taghelpers\BasketRequestHelperFactory::jclinit();
}

