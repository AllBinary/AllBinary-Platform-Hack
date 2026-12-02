// Generated Code Do Not Modify
namespace org\allbinary\game\midlet;

class GameMidletEventHandler extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public static bool $jci_GameMidletEventHandler = false;
    public static dynamic $gameKeyEventHandler = null;

    public static function jclinit(): void {
        if (self::$jci_GameMidletEventHandler) {
            return;
        }
        self::$jci_GameMidletEventHandler = true;
        self::$gameKeyEventHandler = (new \org\allbinary\game\midlet\GameMidletEventHandler())->jinit_GameMidletEventHandler_0();
    }

    public function initFields_GameMidletEventHandler(): this {
        return $this;
    }
    public function jinit_GameMidletEventHandler_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_GameMidletEventHandler();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$gameKeyEventHandler;
    }
    public function process_2(dynamic $eventObject, dynamic $eventListenerInterface): void {
        $gameMidletEventListener = $eventListenerInterface;
        $gameMidletEventListener->onGameEnd_1($eventObject);
    }
}

<<__DynamicallyCallable>>
function jclinit_GameMidletEventHandler(): void {
    \org\allbinary\game\midlet\GameMidletEventHandler::jclinit();
}

