// Generated Code Do Not Modify
namespace admin\taghelpers;

class CustomItemsRequestHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_CustomItemsRequestHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.CustomItemsRequestHelper';
    public static dynamic $FACTORYNAME = 'CustomItemsRequestHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_CustomItemsRequestHelperFactory) {
            return;
        }
        self::$jci_CustomItemsRequestHelperFactory = true;
    }

    public function initFields_CustomItemsRequestHelperFactory(): this {
        return $this;
    }
    public function jinit_CustomItemsRequestHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CustomItemsRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_CustomItemsRequestHelperFactory(): void {
    \admin\taghelpers\CustomItemsRequestHelperFactory::jclinit();
}

