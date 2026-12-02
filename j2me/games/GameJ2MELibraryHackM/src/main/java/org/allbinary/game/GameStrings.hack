// Generated Code Do Not Modify
namespace org\allbinary\game;

class GameStrings extends \java\lang\Object_ {
    public dynamic $PROCESS_TICK = null;
    public dynamic $ON_GAME_INITIALIZED = null;
    public dynamic $UPDATESURFACE = null;
    public dynamic $ON_SET_DISPLAYABLE = null;
    public dynamic $UNPAUSE = null;
    public dynamic $TOGGLE_MENU = null;
    public dynamic $SET_GAME_OVER = null;
    public dynamic $GAME_STATE = null;
    public dynamic $SET_GAME_STATE = null;
    public dynamic $STOP_GAME_CANVAS_RUNNABLE_INTERFACE = null;
    public static bool $jci_GameStrings = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GameStrings) {
            return;
        }
        self::$jci_GameStrings = true;
        self::$instance = (new \org\allbinary\game\GameStrings())->jinit_GameStrings_0();
    }

    public function initFields_GameStrings(): this {
        $this->PROCESS_TICK = 'processTick';
        $this->ON_GAME_INITIALIZED = 'onGameInitialized';
        $this->UPDATESURFACE = 'updateSurface';
        $this->ON_SET_DISPLAYABLE = 'onSetDisplayable';
        $this->UNPAUSE = 'unPause';
        $this->TOGGLE_MENU = 'toggleMenu';
        $this->SET_GAME_OVER = 'setGameOver';
        $this->GAME_STATE = 'Game State: ';
        $this->SET_GAME_STATE = 'setGameState';
        $this->STOP_GAME_CANVAS_RUNNABLE_INTERFACE = 'stopGameCanvasRunnableInterface';
        return $this;
    }

    public function jinit_GameStrings_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GameStrings();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameStrings(): void {
    \org\allbinary\game\GameStrings::jclinit();
}

