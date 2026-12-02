// Generated Code Do Not Modify
namespace org\allbinary\android\input\motion\api1;

class GameInputMotionEventProcessorAPI1 extends \org\allbinary\android\input\motion\BaseGameInputMotionEventProcessor {
    public dynamic $logUtil = null;
    public dynamic $motionRecognizer = null;
    public static bool $jci_GameInputMotionEventProcessorAPI1 = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GameInputMotionEventProcessorAPI1) {
            return;
        }
        self::$jci_GameInputMotionEventProcessorAPI1 = true;
        self::$instance = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_GameInputMotionEventProcessorAPI1(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->motionRecognizer = (new \org\allbinary\input\motion\AllMotionRecognizer())->jinit_AllMotionRecognizer_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        if ((\JR::same(self::$instance, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$instance = (new \org\allbinary\android\input\motion\api1\GameInputMotionEventProcessorAPI1())->jinit_GameInputMotionEventProcessorAPI1_0();
        }
        return self::$instance;
    }
    public function jinit_GameInputMotionEventProcessorAPI1_0(): this {
        $this->jinit_BaseGameInputMotionEventProcessor_0();
        $this->initFields_GameInputMotionEventProcessorAPI1();
        return $this;
    }
    public function process_1(dynamic $motionEvent): void {
        try {
            $x = \JR::d2i($motionEvent->getX_0());
            $y = \JR::d2i($motionEvent->getY_0());
            $action = $motionEvent->getAction_0();
            if (($action == \android\view\MotionEvent::$ACTION_DOWN)) {
                $this->motionRecognizer->processStartMotionEvent_4($x, $y, $motionEvent->getDeviceId_0(), 0);
            } else if ((($action == \android\view\MotionEvent::$ACTION_UP) || ($action == \android\view\MotionEvent::$ACTION_CANCEL))) {
                $this->motionRecognizer->processEndMotionEvent_4($x, $y, $motionEvent->getDeviceId_0(), 0);
            } else if (($action == \android\view\MotionEvent::$ACTION_MOVE)) {
                $this->motionRecognizer->processDraggedMotionEvent_4($x, $y, $motionEvent->getDeviceId_0(), 0);
            }
        } catch (\Throwable $jxN68507) {
            $jcN68507 = \JR::caught($jxN68507);
            if (($jcN68507 is \java\lang\Exception)) {
                $e = $jcN68507;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->PROCESS, $e);
            } else {
                throw $jxN68507;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_GameInputMotionEventProcessorAPI1(): void {
    \org\allbinary\android\input\motion\api1\GameInputMotionEventProcessorAPI1::jclinit();
}

