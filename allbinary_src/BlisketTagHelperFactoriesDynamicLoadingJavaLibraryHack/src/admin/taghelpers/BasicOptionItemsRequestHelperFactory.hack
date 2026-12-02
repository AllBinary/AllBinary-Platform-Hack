// Generated Code Do Not Modify
namespace admin\taghelpers;

class BasicOptionItemsRequestHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_BasicOptionItemsRequestHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.BasicOptionItemsRequestHelper';
    public static dynamic $FACTORYNAME = 'BasicOptionItemsRequestHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_BasicOptionItemsRequestHelperFactory) {
            return;
        }
        self::$jci_BasicOptionItemsRequestHelperFactory = true;
    }

    public function initFields_BasicOptionItemsRequestHelperFactory(): this {
        return $this;
    }
    public function jinit_BasicOptionItemsRequestHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasicOptionItemsRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicOptionItemsRequestHelperFactory(): void {
    \admin\taghelpers\BasicOptionItemsRequestHelperFactory::jclinit();
}

