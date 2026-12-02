// Generated Code Do Not Modify
namespace org\allbinary\game\configuration\event;

class GameInitializedEventHandler extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public static bool $jci_GameInitializedEventHandler = false;
    public static dynamic $gameKeyEventHandler = null;

    public static function jclinit(): void {
        if (self::$jci_GameInitializedEventHandler) {
            return;
        }
        self::$jci_GameInitializedEventHandler = true;
        self::$gameKeyEventHandler = (new \org\allbinary\game\configuration\event\GameInitializedEventHandler())->jinit_GameInitializedEventHandler_0();
    }

    public function initFields_GameInitializedEventHandler(): this {
        return $this;
    }
    public function jinit_GameInitializedEventHandler_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_GameInitializedEventHandler();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$gameKeyEventHandler;
    }
    public function process_2(dynamic $eventObject, dynamic $eventListenerInterface): void {
        $gameInitializedListenerInterface = ($eventListenerInterface);
        $gameInitializedListenerInterface->onGameInitialized_1($eventObject);
    }
}

<<__DynamicallyCallable>>
function jclinit_GameInitializedEventHandler(): void {
    \org\allbinary\game\configuration\event\GameInitializedEventHandler::jclinit();
}

