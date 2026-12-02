// Generated Code Do Not Modify
namespace admin\taghelpers;

class InventoryRequestHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_InventoryRequestHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.InventoryRequestHelper';
    public static dynamic $FACTORYNAME = 'InventoryRequestHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_InventoryRequestHelperFactory) {
            return;
        }
        self::$jci_InventoryRequestHelperFactory = true;
    }

    public function initFields_InventoryRequestHelperFactory(): this {
        return $this;
    }
    public function jinit_InventoryRequestHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InventoryRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_InventoryRequestHelperFactory(): void {
    \admin\taghelpers\InventoryRequestHelperFactory::jclinit();
}

