// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class GameInputProcessorComposite extends \org\allbinary\game\input\PlayerGameInput {
    public dynamic $name = null;
    public dynamic $gameInputProcessorInterface = null;
    public dynamic $NAME_LABEL = null;
    public static bool $jci_GameInputProcessorComposite = false;

    public static function jclinit(): void {
        if (self::$jci_GameInputProcessorComposite) {
            return;
        }
        self::$jci_GameInputProcessorComposite = true;
    }

    public function initFields_GameInputProcessorComposite(): this {
        $this->NAME_LABEL = ' GameInputProcessorInterface: ';
        return $this;
    }
    public function jinit_GameInputProcessorComposite_2(dynamic $name, dynamic $gameInputProcessorInterface): this {
        $this->jinit_PlayerGameInput_3((new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0(), (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0(), -1);
        $this->initFields_GameInputProcessorComposite();
        $this->name = $name;
        $this->gameInputProcessorInterface = $gameInputProcessorInterface;
        return $this;
    }
    public function update_0(): void {
        try {
            $list = $this->getGameKeyEventList_0();
            $this->gameInputProcessorInterface->onInput_1($list);
        } catch (\Throwable $jxN68234) {
            $jcN68234 = \JR::caught($jxN68234);
            if (($jcN68234 is \java\lang\Exception)) {
                $e = $jcN68234;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->UPDATE, $e);
            } else {
                throw $jxN68234;
            }
        }
    }
    public function toString_0(): dynamic {
        return (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1(parent::toString_0())->append_1($this->NAME_LABEL)->append_1($this->name)->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_GameInputProcessorComposite(): void {
    \org\allbinary\game\input\GameInputProcessorComposite::jclinit();
}

