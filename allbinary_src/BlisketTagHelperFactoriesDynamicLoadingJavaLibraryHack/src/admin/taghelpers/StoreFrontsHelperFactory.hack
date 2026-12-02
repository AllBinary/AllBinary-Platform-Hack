// Generated Code Do Not Modify
namespace admin\taghelpers;

class StoreFrontsHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_StoreFrontsHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.StoreFrontsHelper';
    public static dynamic $FACTORYNAME = 'StoreFrontsHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_StoreFrontsHelperFactory) {
            return;
        }
        self::$jci_StoreFrontsHelperFactory = true;
    }

    public function initFields_StoreFrontsHelperFactory(): this {
        return $this;
    }
    public function jinit_StoreFrontsHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_StoreFrontsHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreFrontsHelperFactory(): void {
    \admin\taghelpers\StoreFrontsHelperFactory::jclinit();
}

