// Generated Code Do Not Modify
namespace org\allbinary\game\midlet;

class DemoGameMidletEventHandler extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public static bool $jci_DemoGameMidletEventHandler = false;
    public static dynamic $gameKeyEventHandler = null;

    public static function jclinit(): void {
        if (self::$jci_DemoGameMidletEventHandler) {
            return;
        }
        self::$jci_DemoGameMidletEventHandler = true;
        self::$gameKeyEventHandler = (new \org\allbinary\game\midlet\DemoGameMidletEventHandler())->jinit_DemoGameMidletEventHandler_0();
    }

    public function initFields_DemoGameMidletEventHandler(): this {
        return $this;
    }
    public function jinit_DemoGameMidletEventHandler_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_DemoGameMidletEventHandler();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$gameKeyEventHandler;
    }
    public function process_2(dynamic $eventObject, dynamic $eventListenerInterface): void {
        $demoGameMidletEventListener = $eventListenerInterface;
        $demoGameMidletEventListener->onDemoGameMidletEvent_1($eventObject);
    }
}

<<__DynamicallyCallable>>
function jclinit_DemoGameMidletEventHandler(): void {
    \org\allbinary\game\midlet\DemoGameMidletEventHandler::jclinit();
}

