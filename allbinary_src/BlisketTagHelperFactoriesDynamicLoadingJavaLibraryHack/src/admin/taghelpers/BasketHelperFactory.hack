// Generated Code Do Not Modify
namespace admin\taghelpers;

class BasketHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_BasketHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.BasketHelper';
    public static dynamic $FACTORYNAME = 'BasketHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_BasketHelperFactory) {
            return;
        }
        self::$jci_BasketHelperFactory = true;
    }

    public function initFields_BasketHelperFactory(): this {
        return $this;
    }
    public function jinit_BasketHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasketHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_BasketHelperFactory(): void {
    \admin\taghelpers\BasketHelperFactory::jclinit();
}

