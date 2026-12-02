// Generated Code Do Not Modify
namespace admin\taghelpers;

class BasicGroupItemsRequestHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_BasicGroupItemsRequestHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.BasicGroupItemsRequestHelper';
    public static dynamic $FACTORYNAME = 'BasicGroupItemsRequestHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_BasicGroupItemsRequestHelperFactory) {
            return;
        }
        self::$jci_BasicGroupItemsRequestHelperFactory = true;
    }

    public function initFields_BasicGroupItemsRequestHelperFactory(): this {
        return $this;
    }
    public function jinit_BasicGroupItemsRequestHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasicGroupItemsRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicGroupItemsRequestHelperFactory(): void {
    \admin\taghelpers\BasicGroupItemsRequestHelperFactory::jclinit();
}

