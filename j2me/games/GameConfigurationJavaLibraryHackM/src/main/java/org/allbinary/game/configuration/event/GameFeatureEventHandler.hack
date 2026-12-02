// Generated Code Do Not Modify
namespace org\allbinary\game\configuration\event;

class GameFeatureEventHandler extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public static bool $jci_GameFeatureEventHandler = false;
    public static dynamic $gameKeyEventHandler = null;

    public static function jclinit(): void {
        if (self::$jci_GameFeatureEventHandler) {
            return;
        }
        self::$jci_GameFeatureEventHandler = true;
        self::$gameKeyEventHandler = (new \org\allbinary\game\configuration\event\GameFeatureEventHandler())->jinit_GameFeatureEventHandler_0();
    }

    public function initFields_GameFeatureEventHandler(): this {
        return $this;
    }
    public function jinit_GameFeatureEventHandler_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_GameFeatureEventHandler();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$gameKeyEventHandler;
    }
    public function process_2(dynamic $eventObject, dynamic $eventListenerInterface): void {
        $gameFeatureListenerInterface = ($eventListenerInterface);
        $gameFeatureListenerInterface->onGameFeatureChange_1($eventObject);
    }
}

<<__DynamicallyCallable>>
function jclinit_GameFeatureEventHandler(): void {
    \org\allbinary\game\configuration\event\GameFeatureEventHandler::jclinit();
}

