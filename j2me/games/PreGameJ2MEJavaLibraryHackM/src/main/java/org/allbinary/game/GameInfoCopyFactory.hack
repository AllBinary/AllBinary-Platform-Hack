// Generated Code Do Not Modify
namespace org\allbinary\game;

class GameInfoCopyFactory extends \java\lang\Object_ {
    public static bool $jci_GameInfoCopyFactory = false;

    public static function jclinit(): void {
        if (self::$jci_GameInfoCopyFactory) {
            return;
        }
        self::$jci_GameInfoCopyFactory = true;
    }

    public function initFields_GameInfoCopyFactory(): this {
        return $this;
    }

    public function jinit_GameInfoCopyFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GameInfoCopyFactory();
        return $this;
    }
    public static function getInstanceMaxLevel_2(dynamic $gameInfo, int $maxLevel): dynamic {
        return (new \org\allbinary\game\GameInfo())->jinit_GameInfo_5($gameInfo->getGameType_0(), $gameInfo->getGameMode_0(), $gameInfo->getPlayerType_0(), $maxLevel, $gameInfo->getCurrentLevel_0());
    }
    public static function getInstance_1(dynamic $gameInfo): dynamic {
        return (new \org\allbinary\game\GameInfo())->jinit_GameInfo_5($gameInfo->getGameType_0(), $gameInfo->getGameMode_0(), $gameInfo->getPlayerType_0(), $gameInfo->getHighestLevel_0(), $gameInfo->getCurrentLevel_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_GameInfoCopyFactory(): void {
    \org\allbinary\game\GameInfoCopyFactory::jclinit();
}

