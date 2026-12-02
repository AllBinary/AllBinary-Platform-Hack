// Generated Code Do Not Modify
namespace org\allbinary\game\input\motion\action;

class GameKeyCompleteMotionGestureInputEvent extends \org\allbinary\game\input\CompleteMotionGestureInputEvent implements \org\allbinary\game\input\GameKeyEventSourceInterface {
    public dynamic $gameKeyEventFactory = null;
    public int $SOURCE_ID = 0;
    public dynamic $gameKey = null;
    public dynamic $gameKeyEvent = null;
    public dynamic $inputToGameKeyMapping = null;
    public static bool $jci_GameKeyCompleteMotionGestureInputEvent = false;

    public static function jclinit(): void {
        if (self::$jci_GameKeyCompleteMotionGestureInputEvent) {
            return;
        }
        self::$jci_GameKeyCompleteMotionGestureInputEvent = true;
    }

    public function initFields_GameKeyCompleteMotionGestureInputEvent(): this {
        $this->gameKeyEventFactory = \org\allbinary\game\input\event\GameKeyEventFactory::getInstance_0();
        $this->SOURCE_ID = $this->gameKeyEventFactory->MOTION_GESTURE_SOURCE_ID;
        $this->gameKey = \org\allbinary\game\input\GameKey::$NULL_GAME_KEY;
        $this->gameKeyEvent = \org\allbinary\game\input\event\GameKeyEvent::$NONE;
        return $this;
    }
    public function jinit_GameKeyCompleteMotionGestureInputEvent_3(dynamic $name, dynamic $motionGestureInput, dynamic $inputToGameKeyMapping): this {
        $this->jinit_CompleteMotionGestureInputEvent_2($name, $motionGestureInput);
        $this->initFields_GameKeyCompleteMotionGestureInputEvent();
        $this->inputToGameKeyMapping = $inputToGameKeyMapping;
        \org\allbinary\game\input\motion\action\GameKeyCompleteMotionGestureInputEventFactory::getInstance_0()->add_1($this);
        $this->update_0();
        return $this;
    }
    public function getSourceId_0(): int {
        return $this->SOURCE_ID;
    }
    public function update_0(): void {
        try {
            $this->setGameKey_1($this->inputToGameKeyMapping->getInstance_1($this->getMotionGestureInput_0()->getId_0()));
            $this->setGameKeyEvent_1($this->gameKeyEventFactory->getInstanceForInput_2($this, $this->getGameKey_0()));
        } catch (\Throwable $jxN68482) {
            $jcN68482 = \JR::caught($jxN68482);
            if (($jcN68482 is \java\lang\Exception)) {
                $e = $jcN68482;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->UPDATE, $e);
            } else {
                throw $jxN68482;
            }
        }
    }
    public function setGameKeyEvent_1(dynamic $gameKeyEvent): void {
        $this->gameKeyEvent = $gameKeyEvent;
    }
    public function getGameKeyEvent_0(): dynamic {
        return $this->gameKeyEvent;
    }
    public function setGameKey_1(dynamic $gameKey): void {
        $this->gameKey = $gameKey;
    }
    public function getGameKey_0(): dynamic {
        return $this->gameKey;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameKeyCompleteMotionGestureInputEvent(): void {
    \org\allbinary\game\input\motion\action\GameKeyCompleteMotionGestureInputEvent::jclinit();
}

