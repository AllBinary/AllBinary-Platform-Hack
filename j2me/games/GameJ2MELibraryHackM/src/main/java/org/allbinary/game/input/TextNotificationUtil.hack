// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class TextNotificationUtil extends \java\lang\Object_ {
    public dynamic $TWO = null;
    public dynamic $FALSE = null;
    public dynamic $gameNotificationEventHandler = null;
    public static bool $jci_TextNotificationUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TextNotificationUtil) {
            return;
        }
        self::$jci_TextNotificationUtil = true;
        self::$instance = (new \org\allbinary\game\input\TextNotificationUtil())->jinit_TextNotificationUtil_0();
    }

    public function initFields_TextNotificationUtil(): this {
        $this->TWO = \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->getAt_1(2);
        $this->FALSE = \org\allbinary\logic\java\bool\BooleanFactory::getInstance_0()->FALSE;
        $this->gameNotificationEventHandler = \org\allbinary\game\layer\hud\event\GameNotificationEventHandler::getInstance_0();
        return $this;
    }

    public function jinit_TextNotificationUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TextNotificationUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function fireError_1(dynamic $message): void {
        \org\allbinary\media\audio\PrimaryPlayerQueueFactory::getInstance_0()->add_1(\org\allbinary\media\audio\ErrorSound::getInstance_0());
        $this->fire_1($message);
    }
    public function fireNew_1(dynamic $message): void {
        \org\allbinary\media\audio\PrimaryPlayerQueueFactory::getInstance_0()->add_1(\org\allbinary\media\audio\SelectSound::getInstance_0());
        $this->fire_1($message);
    }
    public function fireSuccess_1(dynamic $message): void {
        \org\allbinary\media\audio\PrimaryPlayerQueueFactory::getInstance_0()->add_1(\org\allbinary\media\audio\SelectSound::getInstance_0());
        $this->fire_1($message);
    }
    public function fire_1(dynamic $message): void {
        $gameNotificationEvent = (new \org\allbinary\game\layer\hud\event\GameNotificationEvent())->jinit_GameNotificationEvent_5($this, $message, $this->TWO, \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->RED, $this->FALSE);
        $this->gameNotificationEventHandler->fireEvent_1($gameNotificationEvent);
    }
}

<<__DynamicallyCallable>>
function jclinit_TextNotificationUtil(): void {
    \org\allbinary\game\input\TextNotificationUtil::jclinit();
}

