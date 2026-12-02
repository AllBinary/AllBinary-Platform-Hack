// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class NoPlayerGameInput extends \org\allbinary\game\input\PlayerGameInput {
    public static bool $jci_NoPlayerGameInput = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_NoPlayerGameInput) {
            return;
        }
        self::$jci_NoPlayerGameInput = true;
        self::$SINGLETON = (new \org\allbinary\game\input\NoPlayerGameInput())->jinit_NoPlayerGameInput_0();
    }

    public function initFields_NoPlayerGameInput(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function jinit_NoPlayerGameInput_0(): this {
        $this->jinit_PlayerGameInput_3((new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0(), (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0(), -1);
        $this->initFields_NoPlayerGameInput();
        return $this;
    }
    public function onDownGameKeyEvent_1(dynamic $gameKeyEvent): void {
    }
    public function onUpGameKeyEvent_1(dynamic $gameKeyEvent): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_NoPlayerGameInput(): void {
    \org\allbinary\game\input\NoPlayerGameInput::jclinit();
}

