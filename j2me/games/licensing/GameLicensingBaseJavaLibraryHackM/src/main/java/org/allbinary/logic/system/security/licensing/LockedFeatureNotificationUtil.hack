// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\licensing;

class LockedFeatureNotificationUtil extends \java\lang\Object_ {
    public dynamic $gameNotificationEvent = null;
    public static bool $jci_LockedFeatureNotificationUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_LockedFeatureNotificationUtil) {
            return;
        }
        self::$jci_LockedFeatureNotificationUtil = true;
        self::$instance = (new \org\allbinary\logic\system\security\licensing\LockedFeatureNotificationUtil())->jinit_LockedFeatureNotificationUtil_0();
    }

    public function initFields_LockedFeatureNotificationUtil(): this {
        $this->gameNotificationEvent = (new \org\allbinary\game\layer\hud\event\GameNotificationEvent())->jinit_GameNotificationEvent_5($this, \org\allbinary\logic\system\security\licensing\LicenseStrings::getInstance_0()->LOCKED, \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->getAt_1(3), \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->RED, \org\allbinary\logic\java\bool\BooleanFactory::getInstance_0()->FALSE);
        return $this;
    }

    public function jinit_LockedFeatureNotificationUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LockedFeatureNotificationUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function fire_0(): void {
        \org\allbinary\media\audio\PrimaryPlayerQueueFactory::getInstance_0()->add_1(\org\allbinary\media\audio\ErrorSound::getInstance_0());
        \org\allbinary\game\layer\hud\event\GameNotificationEventHandler::getInstance_0()->fireEvent_1($this->gameNotificationEvent);
    }
    public function fireWithColor_1(dynamic $basicColor): void {
        \org\allbinary\media\audio\PrimaryPlayerQueueFactory::getInstance_0()->add_1(\org\allbinary\media\audio\ErrorSound::getInstance_0());
        $this->gameNotificationEvent->setBasicColorP_1($basicColor);
        \org\allbinary\game\layer\hud\event\GameNotificationEventHandler::getInstance_0()->fireEvent_1($this->gameNotificationEvent);
    }
}

<<__DynamicallyCallable>>
function jclinit_LockedFeatureNotificationUtil(): void {
    \org\allbinary\logic\system\security\licensing\LockedFeatureNotificationUtil::jclinit();
}

