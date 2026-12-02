// Generated Code Do Not Modify
namespace org\allbinary\android\input\motion;

class TrackballGameInputMotionEventProcessor extends \org\allbinary\android\input\motion\MotionEventProcessor {
    public dynamic $logUtil = null;
    public dynamic $listener = null;
    public dynamic $commonStrings = null;
    public static bool $jci_TrackballGameInputMotionEventProcessor = false;
    public static dynamic $PROCESSOR = null;

    public static function jclinit(): void {
        if (self::$jci_TrackballGameInputMotionEventProcessor) {
            return;
        }
        self::$jci_TrackballGameInputMotionEventProcessor = true;
        self::$PROCESSOR = (new \org\allbinary\android\input\motion\TrackballGameInputMotionEventProcessor())->jinit_TrackballGameInputMotionEventProcessor_0();
    }

    public function initFields_TrackballGameInputMotionEventProcessor(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->listener = (new \org\allbinary\game\input\motion\action\SingleKeyPressGameKeyFromMotionGestureEventListener())->jinit_SingleKeyPressGameKeyFromMotionGestureEventListener_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$PROCESSOR;
    }
    public function jinit_TrackballGameInputMotionEventProcessor_0(): this {
        $this->jinit_MotionEventProcessor_0();
        $this->initFields_TrackballGameInputMotionEventProcessor();
        return $this;
    }
    public function process_1(dynamic $motionEvent): void {
        try {
            $x = $motionEvent->getX_0();
            $y = $motionEvent->getY_0();
            if (($x < 0.0)) {
                $this->listener->onCompleteMotionGestureInputEvent_1(\org\allbinary\input\motion\trackball\action\LeftTrackballInputToGameKeyEventAction::getInstance_0());
            } else if (($x > 0.0)) {
                $this->listener->onCompleteMotionGestureInputEvent_1(\org\allbinary\input\motion\trackball\action\RightTrackballInputToGameKeyEventAction::getInstance_0());
            }
            if (($y < 0.0)) {
                $this->listener->onCompleteMotionGestureInputEvent_1(\org\allbinary\input\motion\trackball\action\UpTrackballInputToGameKeyEventAction::getInstance_0());
            } else if (($y > 0.0)) {
                $this->listener->onCompleteMotionGestureInputEvent_1(\org\allbinary\input\motion\trackball\action\DownTrackballInputToGameKeyEventAction::getInstance_0());
            }
        } catch (\Throwable $jxN68676) {
            $jcN68676 = \JR::caught($jxN68676);
            if (($jcN68676 is \java\lang\Exception)) {
                $e = $jcN68676;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->PROCESS, $e);
            } else {
                throw $jxN68676;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_TrackballGameInputMotionEventProcessor(): void {
    \org\allbinary\android\input\motion\TrackballGameInputMotionEventProcessor::jclinit();
}

