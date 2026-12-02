// Generated Code Do Not Modify
namespace org\allbinary\game\input\motion\action;

class GameKeyCompleteMotionGestureInputEvent extends \org\allbinary\game\input\CompleteMotionGestureInputEvent implements \org\allbinary\game\input\GameKeyEventSourceInterface {
    public dynamic $gameKey = null;
    public dynamic $gameKeyEvent = null;
    public static bool $jci_GameKeyCompleteMotionGestureInputEvent = false;

    public static function jclinit(): void {
        if (self::$jci_GameKeyCompleteMotionGestureInputEvent) {
            return;
        }
        self::$jci_GameKeyCompleteMotionGestureInputEvent = true;
    }

    public function initFields_GameKeyCompleteMotionGestureInputEvent(): this {
        $this->gameKey = \org\allbinary\game\input\GameKey::$NULL_GAME_KEY;
        $this->gameKeyEvent = \org\allbinary\game\input\event\GameKeyEvent::$NONE;
        return $this;
    }
    public function jinit_GameKeyCompleteMotionGestureInputEvent_3(dynamic $name, dynamic $motionGestureInput, dynamic $inputToGameKeyMapping): this {
        $this->jinit_CompleteMotionGestureInputEvent_2($name, $motionGestureInput);
        $this->initFields_GameKeyCompleteMotionGestureInputEvent();
        return $this;
    }
    public function getSourceId_0(): int {
        return 0;
    }
    public function update_0(): void {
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

