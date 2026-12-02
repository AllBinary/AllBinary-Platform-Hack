// Generated Code Do Not Modify
namespace org\allbinary\game\ag\layer\hud\basic\notification;

class GameNotification extends \java\lang\Object_ {
    public dynamic $stringList = null;
    public dynamic $timeList = null;
    public dynamic $colorList = null;
    public static bool $jci_GameNotification = false;
    public static dynamic $NULL_GAME_NOTIFICATION_EVENT = null;

    public static function jclinit(): void {
        if (self::$jci_GameNotification) {
            return;
        }
        self::$jci_GameNotification = true;
        self::$NULL_GAME_NOTIFICATION_EVENT = (new \org\allbinary\game\layer\hud\event\GameNotificationEvent())->jinit_GameNotificationEvent_5(\org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT, \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING, \JR::box('Integer', 0), \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->RED, \org\allbinary\logic\java\bool\BooleanFactory::getInstance_0()->FALSE);
    }

    public function initFields_GameNotification(): this {
        $this->stringList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->timeList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->colorList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }

    public function jinit_GameNotification_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GameNotification();
        return $this;
    }
    public function add_3(dynamic $string, dynamic $seconds, dynamic $basicColor): void {
        if ((!$this->stringList->contains_1($string))) {
            $this->stringList->add_1($string);
            $this->timeList->add_1($seconds);
            $this->colorList->add_1($basicColor);
        }
    }
    public function clear_0(): void {
        $this->stringList->clear_0();
        $this->timeList->clear_0();
        $this->colorList->clear_0();
    }
    public function getSize_0(): int {
        return $this->stringList->size_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_GameNotification(): void {
    \org\allbinary\game\ag\layer\hud\basic\notification\GameNotification::jclinit();
}

