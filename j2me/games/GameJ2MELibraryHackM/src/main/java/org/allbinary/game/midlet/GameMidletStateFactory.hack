// Generated Code Do Not Modify
namespace org\allbinary\game\midlet;

class GameMidletStateFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $currentGameState = null;
    public static bool $jci_GameMidletStateFactory = false;
    public static dynamic $INSTANCE = null;

    public static function jclinit(): void {
        if (self::$jci_GameMidletStateFactory) {
            return;
        }
        self::$jci_GameMidletStateFactory = true;
        self::$INSTANCE = (new \org\allbinary\game\midlet\GameMidletStateFactory())->jinit_GameMidletStateFactory_0();
    }

    public function initFields_GameMidletStateFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->currentGameState = \org\allbinary\game\state\GameStateFactory::getInstance_0()->NO_GAME_STATE;
        return $this;
    }
    public function jinit_GameMidletStateFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GameMidletStateFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$INSTANCE;
    }
    public function getCurrentGameState_0(): dynamic {
        return $this->currentGameState;
    }
    public function setCurrentGameState_1(dynamic $currentGameState): void {
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1(\org\allbinary\string\CommonLabels::getInstance_0()->CURRENT)->append_1(' GameState: ')->append_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->toString_1($currentGameState))->toString_0(), $this, 'setCurrentGameState');
        $this->currentGameState = $currentGameState;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameMidletStateFactory(): void {
    \org\allbinary\game\midlet\GameMidletStateFactory::jclinit();
}

