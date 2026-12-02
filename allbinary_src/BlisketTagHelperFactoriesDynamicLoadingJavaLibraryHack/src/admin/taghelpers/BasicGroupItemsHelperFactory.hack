// Generated Code Do Not Modify
namespace admin\taghelpers;

class BasicGroupItemsHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_BasicGroupItemsHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.BasicGroupItemsHelper';
    public static dynamic $FACTORYNAME = 'BasicGroupItemsHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_BasicGroupItemsHelperFactory) {
            return;
        }
        self::$jci_BasicGroupItemsHelperFactory = true;
    }

    public function initFields_BasicGroupItemsHelperFactory(): this {
        return $this;
    }
    public function jinit_BasicGroupItemsHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasicGroupItemsHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicGroupItemsHelperFactory(): void {
    \admin\taghelpers\BasicGroupItemsHelperFactory::jclinit();
}

