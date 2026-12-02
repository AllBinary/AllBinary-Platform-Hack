// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class GameInputStrings extends \java\lang\Object_ {
    public dynamic $PROCESS_INPUT = null;
    public dynamic $KEY_PRESSED = null;
    public dynamic $KEY_RELEASED = null;
    public dynamic $KEY_REPEATED = null;
    public dynamic $ON_PRESS_GAME_KEY = null;
    public dynamic $ON_DOWN_GAME_KEY = null;
    public dynamic $ON_UP_GAME_KEY = null;
    public dynamic $NO_KEY = null;
    public dynamic $ADD_KEY_EVENT = null;
    public dynamic $REMOVE_KEY_EVENT = null;
    public dynamic $STRAFE_LEFT = null;
    public dynamic $STRAFE_RIGHT = null;
    public dynamic $PROCESS_MOTION_INPUT = null;
    public dynamic $UDPATE_CURRENT_TOUCH_INPUT_FACTORY = null;
    public dynamic $ENABLE_PLAYER_GAME_INPUTS = null;
    public dynamic $ENABLE_PLAYER_GAME_INPUT = null;
    public static bool $jci_GameInputStrings = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GameInputStrings) {
            return;
        }
        self::$jci_GameInputStrings = true;
        self::$instance = (new \org\allbinary\game\input\GameInputStrings())->jinit_GameInputStrings_0();
    }

    public function initFields_GameInputStrings(): this {
        $this->PROCESS_INPUT = 'processInput';
        $this->KEY_PRESSED = 'keyPressed';
        $this->KEY_RELEASED = 'keyReleased';
        $this->KEY_REPEATED = 'keyRepeated';
        $this->ON_PRESS_GAME_KEY = 'onPressGameKeyEvent';
        $this->ON_DOWN_GAME_KEY = 'onDownGameKeyEvent';
        $this->ON_UP_GAME_KEY = 'onUpGameKeyEvent';
        $this->NO_KEY = 'Key Code Not Mapped For Game: ';
        $this->ADD_KEY_EVENT = 'addGameKeyEvent';
        $this->REMOVE_KEY_EVENT = 'removeGameKeyEvent';
        $this->STRAFE_LEFT = 'strafeLeft';
        $this->STRAFE_RIGHT = 'strafeRight';
        $this->PROCESS_MOTION_INPUT = 'processMotionInput';
        $this->UDPATE_CURRENT_TOUCH_INPUT_FACTORY = 'updateCurrentTouchInputFactory';
        $this->ENABLE_PLAYER_GAME_INPUTS = 'Enabling PlayerGameInputs: ';
        $this->ENABLE_PLAYER_GAME_INPUT = 'Enabling PlayerGameInput: ';
        return $this;
    }

    public function jinit_GameInputStrings_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GameInputStrings();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameInputStrings(): void {
    \org\allbinary\game\input\GameInputStrings::jclinit();
}

