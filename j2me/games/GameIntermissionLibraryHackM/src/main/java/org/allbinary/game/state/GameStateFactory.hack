// Generated Code Do Not Modify
namespace org\allbinary\game\state;

class GameStateFactory extends \java\lang\Object_ {
    public int $index = 0;
    public dynamic $NO_GAME_STATE = null;
    public dynamic $PLAYING_GAME_STATE = null;
    public dynamic $SHOW_END_RESULT_GAME_STATE = null;
    public dynamic $SHOW_HIGH_SCORE_GAME_STATE = null;
    public static bool $jci_GameStateFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GameStateFactory) {
            return;
        }
        self::$jci_GameStateFactory = true;
        self::$instance = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_GameStateFactory(): this {
        $this->index = 0;
        $this->NO_GAME_STATE = $this->createGameState_1('NO_GAME_STATE');
        $this->PLAYING_GAME_STATE = $this->createGameState_1('PLAYING_GAME_STATE');
        $this->SHOW_END_RESULT_GAME_STATE = $this->createGameState_1('SHOW_END_RESULT_GAME_STATE');
        $this->SHOW_HIGH_SCORE_GAME_STATE = $this->createGameState_1('SHOW_HIGH_SCORE_GAME_STATE');
        return $this;
    }
    public static function getInstance_0(): dynamic {
        if ((\JR::same(self::$instance, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$instance = (new \org\allbinary\game\state\GameStateFactory())->jinit_GameStateFactory_0();
        }
        return self::$instance;
    }
    public function jinit_GameStateFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GameStateFactory();
        return $this;
    }
    public function createGameState_1(dynamic $name): dynamic {
        return (new \org\allbinary\game\state\GameState())->jinit_GameState_2($name, (() ==> { $jt = $this->index; $this->index = \JR::i32($jt + 1); return $jt; })());
    }
}

<<__DynamicallyCallable>>
function jclinit_GameStateFactory(): void {
    \org\allbinary\game\state\GameStateFactory::jclinit();
}

