// Generated Code Do Not Modify
namespace org\allbinary\game\input\motion\action;

class SingleKeyPressGameKeyFromMotionGestureEventListener extends \org\allbinary\game\input\CompleteMotionGestureInputEventListener {
    public dynamic $logUtil = null;
    public static bool $jci_SingleKeyPressGameKeyFromMotionGestureEventListener = false;

    public static function jclinit(): void {
        if (self::$jci_SingleKeyPressGameKeyFromMotionGestureEventListener) {
            return;
        }
        self::$jci_SingleKeyPressGameKeyFromMotionGestureEventListener = true;
    }

    public function initFields_SingleKeyPressGameKeyFromMotionGestureEventListener(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }

    public function jinit_SingleKeyPressGameKeyFromMotionGestureEventListener_0(): this {
        $this->jinit_CompleteMotionGestureInputEventListener_0();
        $this->initFields_SingleKeyPressGameKeyFromMotionGestureEventListener();
        return $this;
    }
    public function onEvent_1(dynamic $eventObject): void {
        \org\allbinary\logic\communication\log\ForcedLogUtil::log_2(\org\allbinary\logic\util\event\EventStrings::getInstance_0()->PERFORMANCE_MESSAGE, $this);
    }
    public function onCompleteMotionGestureInputEvent_1(dynamic $completeMotionGestureInputEvent): void {
        try {
            $gameKeyCompleteMotionGestureInputEvent = $completeMotionGestureInputEvent;
            $gameKeyEvent = $gameKeyCompleteMotionGestureInputEvent->getGameKeyEvent_0();
            \org\allbinary\game\input\event\PressGameKeyEventHandler::getInstance_0()->fireEvent_1($gameKeyEvent);
        } catch (\Throwable $jxN68851) {
            $jcN68851 = \JR::caught($jxN68851);
            if (($jcN68851 is \java\lang\Exception)) {
                $e = $jcN68851;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, 'onCompleteMotionGestureInputEvent', $e);
            } else {
                throw $jxN68851;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_SingleKeyPressGameKeyFromMotionGestureEventListener(): void {
    \org\allbinary\game\input\motion\action\SingleKeyPressGameKeyFromMotionGestureEventListener::jclinit();
}

