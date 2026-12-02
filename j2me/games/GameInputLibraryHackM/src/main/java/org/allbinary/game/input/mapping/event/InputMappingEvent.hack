// Generated Code Do Not Modify
namespace org\allbinary\game\input\mapping\event;

class InputMappingEvent extends \org\allbinary\logic\util\event\AllBinaryEventObject {
    public dynamic $inputToGameKeyMapping = null;
    public static bool $jci_InputMappingEvent = false;

    public static function jclinit(): void {
        if (self::$jci_InputMappingEvent) {
            return;
        }
        self::$jci_InputMappingEvent = true;
    }

    public function initFields_InputMappingEvent(): this {
        $this->inputToGameKeyMapping = \org\allbinary\game\input\mapping\InputToGameKeyMapping::getNullInstance_0();
        return $this;
    }
    public function jinit_InputMappingEvent_1(dynamic $anyType): this {
        $this->jinit_AllBinaryEventObject_1($anyType);
        $this->initFields_InputMappingEvent();
        return $this;
    }
    public function setInputToGameKeyMapping_1(dynamic $inputToGameKeyMapping): void {
        $this->inputToGameKeyMapping = $inputToGameKeyMapping;
    }
    public function getInputToGameKeyMapping_0(): dynamic {
        return $this->inputToGameKeyMapping;
    }
}

<<__DynamicallyCallable>>
function jclinit_InputMappingEvent(): void {
    \org\allbinary\game\input\mapping\event\InputMappingEvent::jclinit();
}

