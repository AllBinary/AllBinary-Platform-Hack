// Generated Code Do Not Modify
namespace org\allbinary\logic\system\hardware\components\linux;

class Bridge extends \java\lang\Object_ implements \org\allbinary\logic\system\hardware\components\interfaces\HardwareComponentInterface, \org\allbinary\logic\system\hardware\components\interfaces\BridgeInterface {
    public dynamic $data = null;
    public static bool $jci_Bridge = false;

    public static function jclinit(): void {
        if (self::$jci_Bridge) {
            return;
        }
        self::$jci_Bridge = true;
    }

    public function initFields_Bridge(): this {
        return $this;
    }
    public function jinit_Bridge_1(dynamic $data): this {
        $this->jinit_Object_0();
        $this->initFields_Bridge();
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
function jclinit_Bridge(): void {
    \org\allbinary\logic\system\hardware\components\linux\Bridge::jclinit();
}

