// Generated Code Do Not Modify
namespace admin\taghelpers;

class StoreFrontHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_StoreFrontHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.StoreFrontHelper';
    public static dynamic $FACTORYNAME = 'StoreFrontHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_StoreFrontHelperFactory) {
            return;
        }
        self::$jci_StoreFrontHelperFactory = true;
    }

    public function initFields_StoreFrontHelperFactory(): this {
        return $this;
    }
    public function jinit_StoreFrontHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_StoreFrontHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreFrontHelperFactory(): void {
    \admin\taghelpers\StoreFrontHelperFactory::jclinit();
}

