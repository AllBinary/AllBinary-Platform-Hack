// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class EndGameInfo extends \java\lang\Object_ {
    public dynamic $NORMAL_GAME_OVER_WIN = null;
    public dynamic $TEASER_DEMO_GAME_END_LAST_LEVEL = null;
    public dynamic $TEASER_DEMO_GAME_END = null;
    public dynamic $gameOverStr = null;
    public dynamic $winStr = null;
    public static bool $jci_EndGameInfo = false;

    public static function jclinit(): void {
        if (self::$jci_EndGameInfo) {
            return;
        }
        self::$jci_EndGameInfo = true;
    }

    public function initFields_EndGameInfo(): this {
        $this->NORMAL_GAME_OVER_WIN = 'You Won';
        $this->TEASER_DEMO_GAME_END_LAST_LEVEL = 'End of Demo.';
        $this->TEASER_DEMO_GAME_END = 'Demo Game Over.';
        $this->gameOverStr = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        $this->winStr = $this->gameOverStr;
        return $this;
    }

    public function jinit_EndGameInfo_0(): this {
        $this->jinit_Object_0();
        $this->initFields_EndGameInfo();
        return $this;
    }
    public function update_2(dynamic $gameInfo, dynamic $myCanvas): void {
        if ($gameInfo->isLastLevel_0()) {
            $this->setWinStr_1($this->TEASER_DEMO_GAME_END_LAST_LEVEL);
            $this->setGameOverStr_1($this->TEASER_DEMO_GAME_END_LAST_LEVEL);
        } else {
            $this->setWinStr_1($this->NORMAL_GAME_OVER_WIN);
            $this->setGameOverStr_1($this->TEASER_DEMO_GAME_END);
        }
    }
    public function getGameOverStr_0(): dynamic {
        return $this->gameOverStr;
    }
    public function setGameOverStr_1(dynamic $gameOverStr): void {
        $this->gameOverStr = $gameOverStr;
    }
    public function getWinStr_0(): dynamic {
        return $this->winStr;
    }
    public function setWinStr_1(dynamic $winStr): void {
        $this->winStr = $winStr;
    }
}

<<__DynamicallyCallable>>
function jclinit_EndGameInfo(): void {
    \org\allbinary\game\displayable\canvas\EndGameInfo::jclinit();
}

