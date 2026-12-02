// Generated Code Do Not Modify
namespace org\allbinary\game;

class GameInfo extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $gameInfoData = null;
    public dynamic $gameType = null;
    public dynamic $gameMode = null;
    public dynamic $playerType = null;
    public int $highestLevel = 0;
    public int $currentLevel = 0;
    public dynamic $NEW_LEVEL = null;
    public dynamic $SET_CURRENT_LEVEL = null;
    public dynamic $NEXT_GAME_LEVEL = null;
    public static bool $jci_GameInfo = false;
    public static dynamic $NONE = null;
    public static dynamic $LEVEL_NAME = 'LEVEL';

    public static function jclinit(): void {
        if (self::$jci_GameInfo) {
            return;
        }
        self::$jci_GameInfo = true;
        self::$NONE = (new \org\allbinary\game\GameInfo())->jinit_GameInfo_5(\org\allbinary\game\GameTypeFactory::getInstance_0()->NONE, \org\allbinary\game\GameMode::$NONE, \org\allbinary\game\PlayerTypesFactory::getInstance_0()->PLAYER_TYPE_ONE, -1, -1);
    }

    public function initFields_GameInfo(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->gameInfoData = \org\allbinary\game\GameInfoData::getInstance_0();
        $this->NEW_LEVEL = 'New Level: ';
        $this->SET_CURRENT_LEVEL = 'setCurrentLevel';
        $this->NEXT_GAME_LEVEL = 'nextGameLevel';
        return $this;
    }
    public function jinit_GameInfo_5(dynamic $gameType, dynamic $gameMode, dynamic $playerType, int $highestLevel, int $currentLevel): this {
        $this->jinit_Object_0();
        $this->initFields_GameInfo();
        $this->gameType = $gameType;
        $this->gameMode = $gameMode;
        $this->setHighestLevel_1($highestLevel);
        $this->currentLevel = $currentLevel;
        $this->playerType = $playerType;
        return $this;
    }
    public function getGameType_0(): dynamic {
        return $this->gameType;
    }
    public function getGameMode_0(): dynamic {
        return $this->gameMode;
    }
    public function getPlayerType_0(): dynamic {
        return $this->playerType;
    }
    public function getHighestLevel_0(): int {
        return $this->highestLevel;
    }
    public function setHighestLevel_1(int $highestLevel): void {
        $this->highestLevel = $highestLevel;
    }
    public function getCurrentLevel_0(): int {
        return $this->currentLevel;
    }
    public function setCurrentLevel_1(int $currentLevel): void {
        $this->currentLevel = $currentLevel;
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->NEW_LEVEL)->appendint_1($this->getCurrentLevel_0())->toString_0(), $this, $this->SET_CURRENT_LEVEL);
    }
    public function nextGameLevel_0(): void {
        if (($this->getCurrentLevel_0() < $this->getHighestLevel_0())) {
            $this->currentLevel = \JR::i32($this->currentLevel + 1);
        }
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1(\org\allbinary\string\CommonLabels::getInstance_0()->NEXT)->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->SPACE)->append_1($this->NEW_LEVEL)->appendint_1($this->getCurrentLevel_0())->toString_0(), $this, $this->NEXT_GAME_LEVEL);
    }
    public function previousGameLevel_0(): void {
        if (($this->getCurrentLevel_0() > 1)) {
            $this->currentLevel = \JR::i32($this->currentLevel - 1);
        }
    }
    public function isLastLevel_0(): bool {
        if (($this->getCurrentLevel_0() >= $this->getHighestLevel_0())) {
            return true;
        } else {
            return false;
        }
    }
    public function toHashtable_0(): dynamic {
        $hashtable = \org\allbinary\logic\StdUtil::getInstance_0()->createHashtable_0();
        $hashtable->put_2($this->gameInfoData->GAME_TYPE, $this->getGameType_0()->toString_0());
        $hashtable->put_2($this->gameInfoData->GAME_MODE, $this->gameMode->toString_0());
        $hashtable->put_2($this->gameInfoData->PLAYER_TYPE, $this->playerType->toString_0());
        $hashtable->put_2($this->gameInfoData->HIGHEST_LEVEL, \java\lang\Integer::toString_1($this->getHighestLevel_0()));
        $hashtable->put_2($this->gameInfoData->CURRENT_LEVEL, \java\lang\Integer::toString_1($this->currentLevel));
        return $hashtable;
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $commonSeps = \org\allbinary\string\CommonSeps::getInstance_0();
        $stringBuffer->append_1($this->gameInfoData->GAME_TYPE);
        $stringBuffer->append_1($commonSeps->EQUALS);
        $stringBuffer->append_1($this->getGameType_0()->toString_0());
        $stringBuffer->append_1($commonSeps->COMMA_SEP);
        $stringBuffer->append_1($this->gameInfoData->GAME_MODE);
        $stringBuffer->append_1($commonSeps->EQUALS);
        $stringBuffer->append_1($this->gameMode->toString_0());
        $stringBuffer->append_1($commonSeps->COMMA_SEP);
        $stringBuffer->append_1($this->gameInfoData->PLAYER_TYPE);
        $stringBuffer->append_1($commonSeps->EQUALS);
        $stringBuffer->append_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->toString_1($this->playerType));
        $stringBuffer->append_1($commonSeps->COMMA_SEP);
        $stringBuffer->append_1($this->gameInfoData->HIGHEST_LEVEL);
        $stringBuffer->append_1($commonSeps->EQUALS);
        $stringBuffer->appendint_1($this->getHighestLevel_0());
        $stringBuffer->append_1($commonSeps->COMMA_SEP);
        $stringBuffer->append_1($this->gameInfoData->CURRENT_LEVEL);
        $stringBuffer->append_1($commonSeps->EQUALS);
        $stringBuffer->appendint_1($this->currentLevel);
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_GameInfo(): void {
    \org\allbinary\game\GameInfo::jclinit();
}

