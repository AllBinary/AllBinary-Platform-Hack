// Generated Code Do Not Modify
namespace org\allbinary\game\layer\waypoint\event;

class WaypointEventHandler extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public static bool $jci_WaypointEventHandler = false;

    public static function jclinit(): void {
        if (self::$jci_WaypointEventHandler) {
            return;
        }
        self::$jci_WaypointEventHandler = true;
    }

    public function initFields_WaypointEventHandler(): this {
        return $this;
    }
    public function jinit_WaypointEventHandler_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_WaypointEventHandler();
        return $this;
    }
    public function process_2(dynamic $eventObject, dynamic $eventListenerInterface): void {
        $waypointEventListenerInterface = ($eventListenerInterface);
        $waypointEventListenerInterface->onWaypointEvent_1($eventObject);
    }
}

<<__DynamicallyCallable>>
function jclinit_WaypointEventHandler(): void {
    \org\allbinary\game\layer\waypoint\event\WaypointEventHandler::jclinit();
}

