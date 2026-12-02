// Generated Code Do Not Modify
namespace org\allbinary\logic\system\hardware;

class NoHardware extends \java\lang\Object_ implements \org\allbinary\logic\system\hardware\HardwareInterface {
    public static bool $jci_NoHardware = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_NoHardware) {
            return;
        }
        self::$jci_NoHardware = true;
        self::$instance = (new \org\allbinary\logic\system\hardware\NoHardware())->jinit_NoHardware_0();
    }

    public function initFields_NoHardware(): this {
        return $this;
    }

    public function jinit_NoHardware_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NoHardware();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getComponent_1(int $index): dynamic {
        return \org\allbinary\logic\system\hardware\components\interfaces\NoHardwareComponent::getInstance_0();
    }
    public function toString_0(): dynamic {
        return 'No Hardware';
    }
    public function compareTo_1(dynamic $hardwareInterface): bool {
        return true;
    }
    public function difference_1(dynamic $hardwareInterface): dynamic {
        return \org\allbinary\logic\StdUtil::getInstance_0()->NULL_TABLE;
    }
}

<<__DynamicallyCallable>>
function jclinit_NoHardware(): void {
    \org\allbinary\logic\system\hardware\NoHardware::jclinit();
}

