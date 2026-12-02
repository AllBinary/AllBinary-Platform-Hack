// Generated Code Do Not Modify
namespace org\allbinary\game\ag\layer\hud\basic\notification;

class GameNotificationHud extends \org\allbinary\game\graphics\hud\BasicHud implements \org\allbinary\game\layer\hud\event\GameNotificationListenerInterface {
    public dynamic $METHOD_NAME = null;
    public dynamic $lastGameNotificationEvent = null;
    public static bool $jci_GameNotificationHud = false;
    public static dynamic $NULL_GAME_NOTIFICATION = null;

    public static function jclinit(): void {
        if (self::$jci_GameNotificationHud) {
            return;
        }
        self::$jci_GameNotificationHud = true;
        self::$NULL_GAME_NOTIFICATION = (new \org\allbinary\game\ag\layer\hud\basic\notification\GameNotificationHud())->jinit_GameNotificationHud_4(\org\allbinary\game\graphics\hud\BasicHudFactory::getInstance_0()->TOPCENTER, \org\allbinary\game\graphics\hud\BasicHudFactory::getInstance_0()->HORIZONTAL, 0, \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->RED);
    }

    public function initFields_GameNotificationHud(): this {
        $this->METHOD_NAME = 'onGameNotificationEvent';
        $this->lastGameNotificationEvent = \org\allbinary\game\ag\layer\hud\basic\notification\GameNotification::$NULL_GAME_NOTIFICATION_EVENT;
        return $this;
    }
    public function jinit_GameNotificationHud_4(int $location, int $direction, int $bufferZone, dynamic $basicColor): this {
        $this->jinit_BasicHud_4($location, $direction, $bufferZone, $basicColor);
        $this->initFields_GameNotificationHud();
        return $this;
    }
    public function onEvent_1(dynamic $eventObject): void {
        \org\allbinary\logic\communication\log\ForcedLogUtil::log_2(\org\allbinary\logic\util\event\EventStrings::getInstance_0()->PERFORMANCE_MESSAGE, $this);
    }
    public function onGameNotificationEvent_1(dynamic $gameNotificationEvent): void {
        if (($this->lastGameNotificationEvent !== $gameNotificationEvent)) {
            $this->lastGameNotificationEvent = $gameNotificationEvent;
            $this->logUtil->putF_3($gameNotificationEvent->getString_0(), $this, $this->METHOD_NAME);
        }
        $this->add_4($gameNotificationEvent->getString_0(), $gameNotificationEvent->getSeconds_0(), $gameNotificationEvent->getBasicColorP_0(), $gameNotificationEvent->getPermanent_0());
    }
    public function add_4(dynamic $string, dynamic $seconds, dynamic $basicColor, dynamic $permanent): void {
    }
    public function processTick_0(): void {
    }
    public function paint_1(dynamic $graphics): void {
    }
    public function clear_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_GameNotificationHud(): void {
    \org\allbinary\game\ag\layer\hud\basic\notification\GameNotificationHud::jclinit();
}

