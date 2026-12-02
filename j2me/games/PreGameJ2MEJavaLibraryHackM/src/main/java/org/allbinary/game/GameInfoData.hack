// Generated Code Do Not Modify
namespace org\allbinary\game;

class GameInfoData extends \java\lang\Object_ {
    public dynamic $GAME_TYPE = null;
    public dynamic $GAME_MODE = null;
    public dynamic $PLAYER_TYPE = null;
    public dynamic $HIGHEST_LEVEL = null;
    public dynamic $CURRENT_LEVEL = null;
    public dynamic $SOFTWARE_INFORMATION = null;
    public static bool $jci_GameInfoData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GameInfoData) {
            return;
        }
        self::$jci_GameInfoData = true;
        self::$instance = (new \org\allbinary\game\GameInfoData())->jinit_GameInfoData_0();
    }

    public function initFields_GameInfoData(): this {
        $this->GAME_TYPE = 'GAME_TYPE';
        $this->GAME_MODE = 'GAME_MODE';
        $this->PLAYER_TYPE = 'PLAYER_TYPE';
        $this->HIGHEST_LEVEL = 'HIGHEST_LEVEL';
        $this->CURRENT_LEVEL = 'CURRENT_LEVEL';
        $this->SOFTWARE_INFORMATION = 'SOFTWARE_INFORMATION';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_GameInfoData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GameInfoData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameInfoData(): void {
    \org\allbinary\game\GameInfoData::jclinit();
}

