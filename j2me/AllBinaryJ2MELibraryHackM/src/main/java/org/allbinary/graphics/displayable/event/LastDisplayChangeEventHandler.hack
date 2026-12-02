// Generated Code Do Not Modify
namespace org\allbinary\graphics\displayable\event;

class LastDisplayChangeEventHandler extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public static bool $jci_LastDisplayChangeEventHandler = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_LastDisplayChangeEventHandler) {
            return;
        }
        self::$jci_LastDisplayChangeEventHandler = true;
        self::$SINGLETON = (new \org\allbinary\graphics\displayable\event\LastDisplayChangeEventHandler())->jinit_LastDisplayChangeEventHandler_0();
    }

    public function initFields_LastDisplayChangeEventHandler(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function jinit_LastDisplayChangeEventHandler_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_LastDisplayChangeEventHandler();
        return $this;
    }
    public function process_2(dynamic $eventObject, dynamic $eventListenerInterface): void {
        $displayChangeEventListener = ($eventListenerInterface);
        $displayChangeEventListener->onDisplayChangeEvent_1($eventObject);
    }
}

<<__DynamicallyCallable>>
function jclinit_LastDisplayChangeEventHandler(): void {
    \org\allbinary\graphics\displayable\event\LastDisplayChangeEventHandler::jclinit();
}

