// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\inventory;

class InventoryData extends \java\lang\Object_ {
    public static bool $jci_InventoryData = false;
    public static dynamic $INVENTORY = 'INVENTORY';

    public static function jclinit(): void {
        if (self::$jci_InventoryData) {
            return;
        }
        self::$jci_InventoryData = true;
    }

    public function initFields_InventoryData(): this {
        return $this;
    }

    public function jinit_InventoryData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InventoryData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_InventoryData(): void {
    \org\allbinary\business\user\commerce\inventory\InventoryData::jclinit();
}

