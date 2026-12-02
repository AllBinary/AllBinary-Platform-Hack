// Generated Code Do Not Modify
namespace org\allbinary\logic\system\hardware\components\linux;

class Monitor extends \java\lang\Object_ implements \org\allbinary\logic\system\hardware\components\interfaces\HardwareComponentInterface, \org\allbinary\logic\system\hardware\components\interfaces\MonitorInterface {
    public dynamic $data = null;
    public static bool $jci_Monitor = false;

    public static function jclinit(): void {
        if (self::$jci_Monitor) {
            return;
        }
        self::$jci_Monitor = true;
    }

    public function initFields_Monitor(): this {
        return $this;
    }
    public function jinit_Monitor_1(dynamic $data): this {
        $this->jinit_Object_0();
        $this->initFields_Monitor();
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
function jclinit_Monitor(): void {
    \org\allbinary\logic\system\hardware\components\linux\Monitor::jclinit();
}

