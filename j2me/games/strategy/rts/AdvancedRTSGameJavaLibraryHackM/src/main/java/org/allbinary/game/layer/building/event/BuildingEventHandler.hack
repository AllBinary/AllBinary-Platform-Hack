// Generated Code Do Not Modify
namespace org\allbinary\game\layer\building\event;

class BuildingEventHandler extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public static bool $jci_BuildingEventHandler = false;
    public static dynamic $eventHandler = null;

    public static function jclinit(): void {
        if (self::$jci_BuildingEventHandler) {
            return;
        }
        self::$jci_BuildingEventHandler = true;
        self::$eventHandler = (new \org\allbinary\game\layer\building\event\BuildingEventHandler())->jinit_BuildingEventHandler_0();
    }

    public function initFields_BuildingEventHandler(): this {
        return $this;
    }
    public function jinit_BuildingEventHandler_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_BuildingEventHandler();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$eventHandler;
    }
    public function process_2(dynamic $eventObject, dynamic $eventListenerInterface): void {
        $buildingEventListenerInterface = ($eventListenerInterface);
        $buildingEventListenerInterface->onBuildingEvent_1($eventObject);
    }
}

<<__DynamicallyCallable>>
function jclinit_BuildingEventHandler(): void {
    \org\allbinary\game\layer\building\event\BuildingEventHandler::jclinit();
}

