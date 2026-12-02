// Generated Code Do Not Modify
namespace org\allbinary\android\input\motion;

class AnalogControllerConfigurationFactory extends \java\lang\Object_ {
    public int $SCALE_FACTOR = 0;
    public int $SCALE_VALUE = 0;
    public bool $available = false;
    public dynamic $analogControllerConfigurationEvent = null;
    public static bool $jci_AnalogControllerConfigurationFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_AnalogControllerConfigurationFactory) {
            return;
        }
        self::$jci_AnalogControllerConfigurationFactory = true;
        self::$instance = (new \org\allbinary\android\input\motion\AnalogControllerConfigurationFactory())->jinit_AnalogControllerConfigurationFactory_0();
    }

    public function initFields_AnalogControllerConfigurationFactory(): this {
        $this->SCALE_FACTOR = \org\allbinary\logic\math\ScaleFactorFactory::getInstance_0()->DEFAULT_SCALE_FACTOR;
        $this->SCALE_VALUE = \org\allbinary\logic\math\ScaleFactorFactory::getInstance_0()->DEFAULT_SCALE_VALUE;
        $this->analogControllerConfigurationEvent = (new \org\allbinary\android\input\motion\event\AnalogControllerConfigurationEvent())->jinit_AnalogControllerConfigurationEvent_1($this);
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_AnalogControllerConfigurationFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AnalogControllerConfigurationFactory();
        return $this;
    }
    public function isAvailable_0(): bool {
        return $this->available;
    }
    public function setAvailable_1(bool $available): void {
        $this->available = $available;
        \org\allbinary\android\input\motion\event\AnalogControllerConfigurationEventHandler::getInstance_0()->fireEvent_1($this->analogControllerConfigurationEvent);
    }
}

<<__DynamicallyCallable>>
function jclinit_AnalogControllerConfigurationFactory(): void {
    \org\allbinary\android\input\motion\AnalogControllerConfigurationFactory::jclinit();
}

