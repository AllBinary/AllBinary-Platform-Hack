// Generated Code Do Not Modify
namespace org\allbinary\game\layer\building\event;

class LocalPlayerBuildingEventHandler extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public static bool $jci_LocalPlayerBuildingEventHandler = false;
    public static dynamic $eventHandler = null;

    public static function jclinit(): void {
        if (self::$jci_LocalPlayerBuildingEventHandler) {
            return;
        }
        self::$jci_LocalPlayerBuildingEventHandler = true;
        self::$eventHandler = (new \org\allbinary\game\layer\building\event\LocalPlayerBuildingEventHandler())->jinit_LocalPlayerBuildingEventHandler_0();
    }

    public function initFields_LocalPlayerBuildingEventHandler(): this {
        return $this;
    }
    public function jinit_LocalPlayerBuildingEventHandler_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_LocalPlayerBuildingEventHandler();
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
function jclinit_LocalPlayerBuildingEventHandler(): void {
    \org\allbinary\game\layer\building\event\LocalPlayerBuildingEventHandler::jclinit();
}

