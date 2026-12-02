// Generated Code Do Not Modify
namespace org\allbinary\android\input\motion\event;

class AnalogControllerConfigurationEvent extends \org\allbinary\logic\util\event\AllBinaryEventObject {
    public static bool $jci_AnalogControllerConfigurationEvent = false;

    public static function jclinit(): void {
        if (self::$jci_AnalogControllerConfigurationEvent) {
            return;
        }
        self::$jci_AnalogControllerConfigurationEvent = true;
    }

    public function initFields_AnalogControllerConfigurationEvent(): this {
        return $this;
    }
    public function jinit_AnalogControllerConfigurationEvent_1(dynamic $anyType): this {
        $this->jinit_AllBinaryEventObject_1($anyType);
        $this->initFields_AnalogControllerConfigurationEvent();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_AnalogControllerConfigurationEvent(): void {
    \org\allbinary\android\input\motion\event\AnalogControllerConfigurationEvent::jclinit();
}

