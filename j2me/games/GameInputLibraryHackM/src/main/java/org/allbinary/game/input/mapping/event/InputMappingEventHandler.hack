// Generated Code Do Not Modify
namespace org\allbinary\game\input\mapping\event;

class InputMappingEventHandler extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public static bool $jci_InputMappingEventHandler = false;
    public static dynamic $gameKeyEventHandler = null;

    public static function jclinit(): void {
        if (self::$jci_InputMappingEventHandler) {
            return;
        }
        self::$jci_InputMappingEventHandler = true;
        self::$gameKeyEventHandler = (new \org\allbinary\game\input\mapping\event\InputMappingEventHandler())->jinit_InputMappingEventHandler_0();
    }

    public function initFields_InputMappingEventHandler(): this {
        return $this;
    }
    public function jinit_InputMappingEventHandler_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_InputMappingEventHandler();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$gameKeyEventHandler;
    }
    public function process_2(dynamic $eventObject, dynamic $eventListenerInterface): void {
        $inputMappingEventListenerInterface = $eventListenerInterface;
        $inputMappingEventListenerInterface->onInputMappingEvent_1($eventObject);
    }
}

<<__DynamicallyCallable>>
function jclinit_InputMappingEventHandler(): void {
    \org\allbinary\game\input\mapping\event\InputMappingEventHandler::jclinit();
}

