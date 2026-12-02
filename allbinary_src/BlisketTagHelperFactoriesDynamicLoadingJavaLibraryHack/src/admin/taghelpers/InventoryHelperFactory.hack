// Generated Code Do Not Modify
namespace admin\taghelpers;

class InventoryHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_InventoryHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.InventoryHelper';
    public static dynamic $FACTORYNAME = 'InventoryHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_InventoryHelperFactory) {
            return;
        }
        self::$jci_InventoryHelperFactory = true;
    }

    public function initFields_InventoryHelperFactory(): this {
        return $this;
    }
    public function jinit_InventoryHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InventoryHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_InventoryHelperFactory(): void {
    \admin\taghelpers\InventoryHelperFactory::jclinit();
}

