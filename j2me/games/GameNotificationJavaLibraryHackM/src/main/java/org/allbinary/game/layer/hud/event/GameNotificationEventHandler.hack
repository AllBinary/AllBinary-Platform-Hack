// Generated Code Do Not Modify
namespace org\allbinary\game\layer\hud\event;

class GameNotificationEventHandler extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public bool $enabled = false;
    public static bool $jci_GameNotificationEventHandler = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GameNotificationEventHandler) {
            return;
        }
        self::$jci_GameNotificationEventHandler = true;
        self::$instance = (new \org\allbinary\game\layer\hud\event\GameNotificationEventHandler())->jinit_GameNotificationEventHandler_0();
    }

    public function initFields_GameNotificationEventHandler(): this {
        $this->enabled = true;
        return $this;
    }
    public function jinit_GameNotificationEventHandler_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_GameNotificationEventHandler();
        return $this;
    }
    public function removeAllListeners_0(): void {
        $eventListenerInterface = \org\allbinary\logic\util\event\NullEventListener::$NULL_EVENT_LISTENER;
        $list = $this->eventListenerInterfaceList;
        if (($list->size_0() > 0)) {
            $eventListenerInterface = $list->objectArray->a[0];
        }
        parent::removeAllListeners_0();
        if ((!\JR::same($eventListenerInterface, \org\allbinary\logic\util\event\NullEventListener::$NULL_EVENT_LISTENER))) {
            $this->addListenerInterface_1($eventListenerInterface);
        }
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function process_2(dynamic $eventObject, dynamic $eventListenerInterface): void {
        if ((!$this->enabled)) {
            return;
        }
        $gameNotificationListenerInterface = $eventListenerInterface;
        $gameNotificationListenerInterface->onGameNotificationEvent_1($eventObject);
    }
}

<<__DynamicallyCallable>>
function jclinit_GameNotificationEventHandler(): void {
    \org\allbinary\game\layer\hud\event\GameNotificationEventHandler::jclinit();
}

