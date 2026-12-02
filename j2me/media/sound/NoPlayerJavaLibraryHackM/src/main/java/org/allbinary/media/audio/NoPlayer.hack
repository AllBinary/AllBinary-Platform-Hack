// Generated Code Do Not Modify
namespace org\allbinary\media\audio;

class NoPlayer extends \org\allbinary\media\audio\BasicPlayer {
    public static bool $jci_NoPlayer = false;
    public static dynamic $NO_PLAYER = null;

    public static function jclinit(): void {
        if (self::$jci_NoPlayer) {
            return;
        }
        self::$jci_NoPlayer = true;
        self::$NO_PLAYER = (new \org\allbinary\media\audio\NoPlayer())->jinit_NoPlayer_0();
    }

    public function initFields_NoPlayer(): this {
        return $this;
    }
    public function jinit_NoPlayer_0(): this {
        $this->jinit_BasicPlayer_0();
        $this->initFields_NoPlayer();
        return $this;
    }
    public function close_0(): void {
    }
    public function getContentType_0(): dynamic {
        return \org\allbinary\logic\string\StringUtil::getInstance_0()->NULL_STRING;
    }
    public function getControl_1(dynamic $controlType): dynamic {
        return (new \org\allbinary\media\audio\NullControl())->jinit_NullControl_0();
    }
    public function getControls_0(): dynamic {
        return \JR::newArray(0, null);
    }
}

<<__DynamicallyCallable>>
function jclinit_NoPlayer(): void {
    \org\allbinary\media\audio\NoPlayer::jclinit();
}

