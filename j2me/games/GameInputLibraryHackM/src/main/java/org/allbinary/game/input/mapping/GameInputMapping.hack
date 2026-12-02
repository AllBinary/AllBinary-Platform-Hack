// Generated Code Do Not Modify
namespace org\allbinary\game\input\mapping;

class GameInputMapping extends \java\lang\Object_ {
    public dynamic $name = null;
    public dynamic $gameKey = null;
    public static bool $jci_GameInputMapping = false;

    public static function jclinit(): void {
        if (self::$jci_GameInputMapping) {
            return;
        }
        self::$jci_GameInputMapping = true;
    }

    public function initFields_GameInputMapping(): this {
        $this->name = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        $this->gameKey = \org\allbinary\game\input\GameKey::$NULL_GAME_KEY;
        return $this;
    }
    public function jinit_GameInputMapping_2(dynamic $name, dynamic $gameKey): this {
        $this->jinit_Object_0();
        $this->initFields_GameInputMapping();
        $this->setName_1($name);
        $this->setGameKey_1($gameKey);
        return $this;
    }
    public function setGameKey_1(dynamic $gameKey): void {
        $this->gameKey = $gameKey;
    }
    public function getGameKey_0(): dynamic {
        return $this->gameKey;
    }
    public function setName_1(dynamic $name): void {
        $this->name = $name;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameInputMapping(): void {
    \org\allbinary\game\input\mapping\GameInputMapping::jclinit();
}

