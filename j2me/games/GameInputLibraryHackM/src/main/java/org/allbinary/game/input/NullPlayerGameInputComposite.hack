// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class NullPlayerGameInputComposite extends \java\lang\Object_ implements \org\allbinary\game\input\PlayerGameInputCompositeInterface {
    public static bool $jci_NullPlayerGameInputComposite = false;
    public static dynamic $NULL_PLAYER_GAME_INPUT_COMPOSITE = null;

    public static function jclinit(): void {
        if (self::$jci_NullPlayerGameInputComposite) {
            return;
        }
        self::$jci_NullPlayerGameInputComposite = true;
        self::$NULL_PLAYER_GAME_INPUT_COMPOSITE = (new \org\allbinary\game\input\NullPlayerGameInputComposite())->jinit_NullPlayerGameInputComposite_0();
    }

    public function initFields_NullPlayerGameInputComposite(): this {
        return $this;
    }

    public function jinit_NullPlayerGameInputComposite_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NullPlayerGameInputComposite();
        return $this;
    }
    public function getName_0(): dynamic {
        return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
    }
    public function processInput_1(dynamic $layerManager): void {
    }
    public function initInputProcessors_0(): void {
    }
    public function getPlayerGameInput_0(): dynamic {
        return \org\allbinary\game\input\NoPlayerGameInput::getInstance_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_NullPlayerGameInputComposite(): void {
    \org\allbinary\game\input\NullPlayerGameInputComposite::jclinit();
}

