// Generated Code Do Not Modify
namespace org\allbinary\game\tracking;

class TrackingEventHandler extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public static bool $jci_TrackingEventHandler = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TrackingEventHandler) {
            return;
        }
        self::$jci_TrackingEventHandler = true;
        self::$instance = (new \org\allbinary\game\tracking\TrackingEventHandler())->jinit_TrackingEventHandler_0();
    }

    public function initFields_TrackingEventHandler(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_TrackingEventHandler_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_TrackingEventHandler();
        return $this;
    }
    public function process_2(dynamic $eventObject, dynamic $eventListenerInterface): void {
        $trackingEventListenerInterface = $eventListenerInterface;
        $trackingEventListenerInterface->onMovement_1($eventObject);
    }
}

<<__DynamicallyCallable>>
function jclinit_TrackingEventHandler(): void {
    \org\allbinary\game\tracking\TrackingEventHandler::jclinit();
}

