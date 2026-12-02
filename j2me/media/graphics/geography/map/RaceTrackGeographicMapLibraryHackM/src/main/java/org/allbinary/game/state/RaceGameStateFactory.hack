// Generated Code Do Not Modify
namespace org\allbinary\game\state;

class RaceGameStateFactory extends \java\lang\Object_ {
    public dynamic $START_GAME_STATE = null;
    public dynamic $YELLOW_LIGHT_GAME_STATE = null;
    public dynamic $RED_LIGHT_GAME_STATE = null;
    public static bool $jci_RaceGameStateFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_RaceGameStateFactory) {
            return;
        }
        self::$jci_RaceGameStateFactory = true;
        self::$instance = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_RaceGameStateFactory(): this {
        $this->START_GAME_STATE = \org\allbinary\game\state\GameStateFactory::getInstance_0()->createGameState_1('START_GAME_STATE');
        $this->YELLOW_LIGHT_GAME_STATE = \org\allbinary\game\state\GameStateFactory::getInstance_0()->createGameState_1('YELLOW_LIGHT_GAME_STATE');
        $this->RED_LIGHT_GAME_STATE = \org\allbinary\game\state\GameStateFactory::getInstance_0()->createGameState_1('RED_LIGHT_GAME_STATE');
        return $this;
    }

    public function jinit_RaceGameStateFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_RaceGameStateFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        if ((\JR::same(self::$instance, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$instance = (new \org\allbinary\game\state\RaceGameStateFactory())->jinit_RaceGameStateFactory_0();
        }
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_RaceGameStateFactory(): void {
    \org\allbinary\game\state\RaceGameStateFactory::jclinit();
}

