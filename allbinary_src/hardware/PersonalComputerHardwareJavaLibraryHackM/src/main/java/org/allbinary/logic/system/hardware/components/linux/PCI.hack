// Generated Code Do Not Modify
namespace org\allbinary\logic\system\hardware\components\linux;

class PCI extends \java\lang\Object_ implements \org\allbinary\logic\system\hardware\components\interfaces\HardwareComponentInterface, \org\allbinary\logic\system\hardware\components\interfaces\VideoInterface {
    public dynamic $data = null;
    public static bool $jci_PCI = false;

    public static function jclinit(): void {
        if (self::$jci_PCI) {
            return;
        }
        self::$jci_PCI = true;
    }

    public function initFields_PCI(): this {
        return $this;
    }
    public function jinit_PCI_1(dynamic $data): this {
        $this->jinit_Object_0();
        $this->initFields_PCI();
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
function jclinit_PCI(): void {
    \org\allbinary\logic\system\hardware\components\linux\PCI::jclinit();
}

