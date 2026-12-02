// Generated Code Do Not Modify
namespace org\allbinary\game\rts\technology\event;

class TechEventHandler extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public static bool $jci_TechEventHandler = false;
    public static dynamic $eventHandler = null;

    public static function jclinit(): void {
        if (self::$jci_TechEventHandler) {
            return;
        }
        self::$jci_TechEventHandler = true;
        self::$eventHandler = (new \org\allbinary\game\rts\technology\event\TechEventHandler())->jinit_TechEventHandler_0();
    }

    public function initFields_TechEventHandler(): this {
        return $this;
    }
    public function jinit_TechEventHandler_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_TechEventHandler();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$eventHandler;
    }
    public function process_2(dynamic $eventObject, dynamic $eventListenerInterface): void {
        $techEventListenerInterface = ($eventListenerInterface);
        $techEventListenerInterface->onTechEvent_1($eventObject);
    }
}

<<__DynamicallyCallable>>
function jclinit_TechEventHandler(): void {
    \org\allbinary\game\rts\technology\event\TechEventHandler::jclinit();
}

