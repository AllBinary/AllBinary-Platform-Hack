// Generated Code Do Not Modify
namespace org\allbinary\logic\system\hardware\components\interfaces;

class NoHardwareComponent extends \java\lang\Object_ implements \org\allbinary\logic\system\hardware\components\interfaces\HardwareComponentInterface {
    public static bool $jci_NoHardwareComponent = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_NoHardwareComponent) {
            return;
        }
        self::$jci_NoHardwareComponent = true;
        self::$instance = (new \org\allbinary\logic\system\hardware\components\interfaces\NoHardwareComponent())->jinit_NoHardwareComponent_0();
    }

    public function initFields_NoHardwareComponent(): this {
        return $this;
    }

    public function jinit_NoHardwareComponent_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NoHardwareComponent();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function compareTo_1(dynamic $componentInterface): bool {
        if ((\JR::same($this, $componentInterface))) {
            return true;
        }
        return false;
    }
    public function toString_0(): dynamic {
        return \org\allbinary\logic\string\StringUtil::getInstance_0()->NULL_STRING;
    }
}

<<__DynamicallyCallable>>
function jclinit_NoHardwareComponent(): void {
    \org\allbinary\logic\system\hardware\components\interfaces\NoHardwareComponent::jclinit();
}

