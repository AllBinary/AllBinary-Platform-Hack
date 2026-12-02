// Generated Code Do Not Modify
namespace org\allbinary\business\init\db;

class InventoryDbInitInfo extends \org\allbinary\business\init\db\DbInitInfo {
    public static bool $jci_InventoryDbInitInfo = false;
    public static dynamic $INITFILE = 'inventorydbinitdata.dat';

    public static function jclinit(): void {
        if (self::$jci_InventoryDbInitInfo) {
            return;
        }
        self::$jci_InventoryDbInitInfo = true;
    }

    public function initFields_InventoryDbInitInfo(): this {
        return $this;
    }
    public function jinit_InventoryDbInitInfo_0(): this {
        $this->jinit_DbInitInfo_2(self::$INITFILE, true);
        $this->initFields_InventoryDbInitInfo();
        return $this;
    }
    public function jinit_InventoryDbInitInfo_1(bool $read): this {
        $this->jinit_DbInitInfo_2(self::$INITFILE, $read);
        $this->initFields_InventoryDbInitInfo();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_InventoryDbInitInfo(): void {
    \org\allbinary\business\init\db\InventoryDbInitInfo::jclinit();
}

