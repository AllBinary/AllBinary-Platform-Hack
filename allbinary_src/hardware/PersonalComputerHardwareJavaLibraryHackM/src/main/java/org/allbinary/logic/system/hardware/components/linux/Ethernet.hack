// Generated Code Do Not Modify
namespace org\allbinary\logic\system\hardware\components\linux;

class Ethernet extends \java\lang\Object_ implements \org\allbinary\logic\system\hardware\components\interfaces\HardwareComponentInterface, \org\allbinary\logic\system\hardware\components\interfaces\EthernetInterface {
    public dynamic $data = null;
    public static bool $jci_Ethernet = false;

    public static function jclinit(): void {
        if (self::$jci_Ethernet) {
            return;
        }
        self::$jci_Ethernet = true;
    }

    public function initFields_Ethernet(): this {
        return $this;
    }
    public function jinit_Ethernet_1(dynamic $data): this {
        $this->jinit_Object_0();
        $this->initFields_Ethernet();
        $this->data = $data;
        return $this;
    }
    public function compareTo_1(dynamic $componentInterface): bool {
        return true;
    }
    public function toString_0(): dynamic {
        return $this->data;
    }
}

<<__DynamicallyCallable>>
function jclinit_Ethernet(): void {
    \org\allbinary\logic\system\hardware\components\linux\Ethernet::jclinit();
}

