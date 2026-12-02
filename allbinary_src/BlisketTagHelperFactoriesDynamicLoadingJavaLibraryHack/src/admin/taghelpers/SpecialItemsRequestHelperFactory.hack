// Generated Code Do Not Modify
namespace admin\taghelpers;

class SpecialItemsRequestHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_SpecialItemsRequestHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.SpecialItemsRequestHelper';
    public static dynamic $FACTORYNAME = 'SpecialItemsRequestHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_SpecialItemsRequestHelperFactory) {
            return;
        }
        self::$jci_SpecialItemsRequestHelperFactory = true;
    }

    public function initFields_SpecialItemsRequestHelperFactory(): this {
        return $this;
    }
    public function jinit_SpecialItemsRequestHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_SpecialItemsRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_SpecialItemsRequestHelperFactory(): void {
    \admin\taghelpers\SpecialItemsRequestHelperFactory::jclinit();
}

