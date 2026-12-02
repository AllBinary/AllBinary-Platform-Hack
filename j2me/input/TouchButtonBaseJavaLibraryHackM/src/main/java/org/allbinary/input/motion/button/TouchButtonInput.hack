// Generated Code Do Not Modify
namespace org\allbinary\input\motion\button;

class TouchButtonInput extends \org\allbinary\game\input\Input implements \org\allbinary\game\input\GameKeyEventSourceInterface {
    public dynamic $logUtil = null;
    public dynamic $gameKeyEventFactory = null;
    public int $TOUCH_BUTTON_SOURCE_ID = 0;
    public dynamic $gameKeyEvent = null;
    public static bool $jci_TouchButtonInput = false;

    public static function jclinit(): void {
        if (self::$jci_TouchButtonInput) {
            return;
        }
        self::$jci_TouchButtonInput = true;
    }

    public function initFields_TouchButtonInput(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->gameKeyEventFactory = \org\allbinary\game\input\event\GameKeyEventFactory::getInstance_0();
        $this->TOUCH_BUTTON_SOURCE_ID = $this->gameKeyEventFactory->TOUCH_BUTTON_SOURCE_ID;
        $this->gameKeyEvent = \org\allbinary\game\input\event\GameKeyEvent::$NONE;
        return $this;
    }
    public function jinit_TouchButtonInput_2(int $id, dynamic $name): this {
        $this->jinit_Input_2($id, $name);
        $this->initFields_TouchButtonInput();
        $inputFactory = \org\allbinary\game\input\InputFactory::getInstance_0();
        $inputFactory->add_2($this->getId_0(), $this);
        return $this;
    }
    public function update_1(dynamic $inputToGameKeyMapping): void {
        try {
            $gameKey = $inputToGameKeyMapping->getInstance_1($this->getId_0());
            $this->gameKeyEvent = $this->gameKeyEventFactory->getInstanceForInput_2($this, $gameKey);
        } catch (\Throwable $jxN69210) {
            $jcN69210 = \JR::caught($jxN69210);
            if (($jcN69210 is \java\lang\Exception)) {
                $e = $jcN69210;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->UPDATE, $e);
            } else {
                throw $jxN69210;
            }
        }
    }
    public function getSourceId_0(): int {
        return $this->TOUCH_BUTTON_SOURCE_ID;
    }
    public function getGameKeyEvent_0(): dynamic {
        return $this->gameKeyEvent;
    }
}

<<__DynamicallyCallable>>
function jclinit_TouchButtonInput(): void {
    \org\allbinary\input\motion\button\TouchButtonInput::jclinit();
}

