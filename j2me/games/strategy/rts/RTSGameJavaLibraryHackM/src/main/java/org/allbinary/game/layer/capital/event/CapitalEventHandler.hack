// Generated Code Do Not Modify
namespace org\allbinary\game\layer\capital\event;

class CapitalEventHandler extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public static bool $jci_CapitalEventHandler = false;

    public static function jclinit(): void {
        if (self::$jci_CapitalEventHandler) {
            return;
        }
        self::$jci_CapitalEventHandler = true;
    }

    public function initFields_CapitalEventHandler(): this {
        return $this;
    }
    public function jinit_CapitalEventHandler_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_CapitalEventHandler();
        return $this;
    }
    public function process_2(dynamic $eventObject, dynamic $eventListenerInterface): void {
        $capitalEventListenerInterface = ($eventListenerInterface);
        $capitalEventListenerInterface->onCapitalChangeEvent_1($eventObject);
    }
}

<<__DynamicallyCallable>>
function jclinit_CapitalEventHandler(): void {
    \org\allbinary\game\layer\capital\event\CapitalEventHandler::jclinit();
}

