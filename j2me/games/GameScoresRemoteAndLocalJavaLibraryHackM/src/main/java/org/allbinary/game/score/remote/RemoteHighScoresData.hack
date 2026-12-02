// Generated Code Do Not Modify
namespace org\allbinary\game\score\remote;

class RemoteHighScoresData extends \java\lang\Object_ {
    public dynamic $HIGH_SCORES = null;
    public dynamic $CUSTOMER_USER_NAME = null;
    public dynamic $DISPLAY_NAME = null;
    public dynamic $SCORE = null;
    public dynamic $GAME_INFO = null;
    public dynamic $GAME_CONFIGURATION = null;
    public static bool $jci_RemoteHighScoresData = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_RemoteHighScoresData) {
            return;
        }
        self::$jci_RemoteHighScoresData = true;
        self::$SINGLETON = (new \org\allbinary\game\score\remote\RemoteHighScoresData())->jinit_RemoteHighScoresData_0();
    }

    public function initFields_RemoteHighScoresData(): this {
        $this->HIGH_SCORES = 'HIGH_SCORES';
        $this->CUSTOMER_USER_NAME = 'CUSTOMER_USER_NAME';
        $this->DISPLAY_NAME = 'DISPLAY_NAME';
        $this->SCORE = 'SCORE';
        $this->GAME_INFO = 'GAME_INFO';
        $this->GAME_CONFIGURATION = 'GAME_CONFIGURATION';
        return $this;
    }

    public function jinit_RemoteHighScoresData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_RemoteHighScoresData();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
}

<<__DynamicallyCallable>>
function jclinit_RemoteHighScoresData(): void {
    \org\allbinary\game\score\remote\RemoteHighScoresData::jclinit();
}

