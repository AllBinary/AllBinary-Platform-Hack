// Generated Code Do Not Modify
namespace org\allbinary\game\input\motion\action;

class GameKeyFromMotionGestureEventListener extends \org\allbinary\game\input\CompleteMotionGestureInputEventListener {
    public dynamic $logUtil = null;
    public dynamic $previousGameKeyEvent = null;
    public static bool $jci_GameKeyFromMotionGestureEventListener = false;

    public static function jclinit(): void {
        if (self::$jci_GameKeyFromMotionGestureEventListener) {
            return;
        }
        self::$jci_GameKeyFromMotionGestureEventListener = true;
    }

    public function initFields_GameKeyFromMotionGestureEventListener(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->previousGameKeyEvent = \org\allbinary\game\input\event\GameKeyEvent::$NONE;
        return $this;
    }

    public function jinit_GameKeyFromMotionGestureEventListener_0(): this {
        $this->jinit_CompleteMotionGestureInputEventListener_0();
        $this->initFields_GameKeyFromMotionGestureEventListener();
        return $this;
    }
    public function onEvent_1(dynamic $eventObject): void {
        \org\allbinary\logic\communication\log\ForcedLogUtil::log_2(\org\allbinary\logic\util\event\EventStrings::getInstance_0()->PERFORMANCE_MESSAGE, $this);
    }
    public function onCompleteMotionGestureInputEvent_1(dynamic $completeMotionGestureInputEvent): void {
        try {
            $gameKeyCompleteMotionGestureInputEvent = $completeMotionGestureInputEvent;
            $gameKeyEvent = $gameKeyCompleteMotionGestureInputEvent->getGameKeyEvent_0();
            if (($gameKeyEvent !== $this->previousGameKeyEvent)) {
                if ((!\JR::same($this->previousGameKeyEvent, \org\allbinary\game\input\event\GameKeyEvent::$NONE))) {
                    \org\allbinary\game\input\event\UpGameKeyEventHandler::getInstance_0()->fireEvent_1($this->previousGameKeyEvent);
                }
                $this->previousGameKeyEvent = $gameKeyEvent;
                if ((($gameKeyEvent !== null) && (!\JR::same($gameKeyEvent, \org\allbinary\game\input\event\GameKeyEvent::$NONE)))) {
                    \org\allbinary\game\input\event\DownGameKeyEventHandler::getInstance_0()->fireEvent_1($gameKeyEvent);
                }
            }
        } catch (\Throwable $jxN69232) {
            $jcN69232 = \JR::caught($jxN69232);
            if (($jcN69232 is \java\lang\Exception)) {
                $e = $jcN69232;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, 'onCompleteMotionGestureInputEvent', $e);
            } else {
                throw $jxN69232;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_GameKeyFromMotionGestureEventListener(): void {
    \org\allbinary\game\input\motion\action\GameKeyFromMotionGestureEventListener::jclinit();
}

