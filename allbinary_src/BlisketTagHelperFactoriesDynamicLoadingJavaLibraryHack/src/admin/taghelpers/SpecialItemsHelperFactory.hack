// Generated Code Do Not Modify
namespace admin\taghelpers;

class SpecialItemsHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_SpecialItemsHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.SpecialItemsHelper';
    public static dynamic $FACTORYNAME = 'SpecialItemsHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_SpecialItemsHelperFactory) {
            return;
        }
        self::$jci_SpecialItemsHelperFactory = true;
    }

    public function initFields_SpecialItemsHelperFactory(): this {
        return $this;
    }
    public function jinit_SpecialItemsHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_SpecialItemsHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_SpecialItemsHelperFactory(): void {
    \admin\taghelpers\SpecialItemsHelperFactory::jclinit();
}

