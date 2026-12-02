// Generated Code Do Not Modify
namespace admin\taghelpers;

class CustomItemsHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_CustomItemsHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.CustomItemsHelper';
    public static dynamic $FACTORYNAME = 'CustomItemselperFactory';

    public static function jclinit(): void {
        if (self::$jci_CustomItemsHelperFactory) {
            return;
        }
        self::$jci_CustomItemsHelperFactory = true;
    }

    public function initFields_CustomItemsHelperFactory(): this {
        return $this;
    }
    public function jinit_CustomItemsHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CustomItemsHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_CustomItemsHelperFactory(): void {
    \admin\taghelpers\CustomItemsHelperFactory::jclinit();
}

