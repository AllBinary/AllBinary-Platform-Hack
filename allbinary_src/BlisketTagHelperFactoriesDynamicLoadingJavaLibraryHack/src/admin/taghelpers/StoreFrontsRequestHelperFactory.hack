// Generated Code Do Not Modify
namespace admin\taghelpers;

class StoreFrontsRequestHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_StoreFrontsRequestHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.StoreFrontsRequestHelper';
    public static dynamic $FACTORYNAME = 'StoreFrontsRequestHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_StoreFrontsRequestHelperFactory) {
            return;
        }
        self::$jci_StoreFrontsRequestHelperFactory = true;
    }

    public function initFields_StoreFrontsRequestHelperFactory(): this {
        return $this;
    }
    public function jinit_StoreFrontsRequestHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_StoreFrontsRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreFrontsRequestHelperFactory(): void {
    \admin\taghelpers\StoreFrontsRequestHelperFactory::jclinit();
}

