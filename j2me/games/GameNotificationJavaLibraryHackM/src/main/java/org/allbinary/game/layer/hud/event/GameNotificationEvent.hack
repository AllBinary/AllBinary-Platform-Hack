// Generated Code Do Not Modify
namespace org\allbinary\game\layer\hud\event;

class GameNotificationEvent extends \org\allbinary\logic\util\event\AllBinaryEventObject {
    public dynamic $string = null;
    public dynamic $seconds = null;
    public dynamic $basicColor = null;
    public dynamic $removeable = null;
    public static bool $jci_GameNotificationEvent = false;

    public static function jclinit(): void {
        if (self::$jci_GameNotificationEvent) {
            return;
        }
        self::$jci_GameNotificationEvent = true;
    }

    public function initFields_GameNotificationEvent(): this {
        $this->string = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        $this->basicColor = \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->BLACK;
        return $this;
    }
    public function jinit_GameNotificationEvent_5(dynamic $anyType, dynamic $string, dynamic $seconds, dynamic $basicColor, dynamic $permanent): this {
        $this->jinit_AllBinaryEventObject_1($anyType);
        $this->initFields_GameNotificationEvent();
        $this->setString_1($string);
        $this->seconds = $seconds;
        $this->setBasicColorP_1($basicColor);
        $this->removeable = $permanent;
        return $this;
    }
    public function getString_0(): dynamic {
        return $this->string;
    }
    public function getSeconds_0(): dynamic {
        return $this->seconds;
    }
    public function getBasicColorP_0(): dynamic {
        return $this->basicColor;
    }
    public function getPermanent_0(): dynamic {
        return $this->removeable;
    }
    public function setString_1(dynamic $string): void {
        $this->string = $string;
    }
    public function setBasicColorP_1(dynamic $basicColor): void {
        $this->basicColor = $basicColor;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameNotificationEvent(): void {
    \org\allbinary\game\layer\hud\event\GameNotificationEvent::jclinit();
}

