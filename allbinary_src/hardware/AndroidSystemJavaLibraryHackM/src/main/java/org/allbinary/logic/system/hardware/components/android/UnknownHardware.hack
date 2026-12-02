// Generated Code Do Not Modify
namespace org\allbinary\logic\system\hardware\components\android;

class UnknownHardware extends \java\lang\Object_ implements \org\allbinary\logic\system\hardware\components\interfaces\HardwareComponentInterface {
    public dynamic $data = null;
    public static bool $jci_UnknownHardware = false;

    public static function jclinit(): void {
        if (self::$jci_UnknownHardware) {
            return;
        }
        self::$jci_UnknownHardware = true;
    }

    public function initFields_UnknownHardware(): this {
        return $this;
    }
    public function jinit_UnknownHardware_1(dynamic $data): this {
        $this->jinit_Object_0();
        $this->initFields_UnknownHardware();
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
function jclinit_UnknownHardware(): void {
    \org\allbinary\logic\system\hardware\components\android\UnknownHardware::jclinit();
}

