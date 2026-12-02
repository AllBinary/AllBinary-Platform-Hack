// Generated Code Do Not Modify
namespace org\allbinary\input\motion\gesture\observer;

class GameMotionGestureListener extends \java\lang\Object_ implements \org\allbinary\input\motion\gesture\observer\MotionGestureEventListener {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $motionGestureCollection = null;
    public dynamic $touchGestureCollection = null;
    public dynamic $signed = null;
    public static bool $jci_GameMotionGestureListener = false;

    public static function jclinit(): void {
        if (self::$jci_GameMotionGestureListener) {
            return;
        }
        self::$jci_GameMotionGestureListener = true;
    }

    public function initFields_GameMotionGestureListener(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->motionGestureCollection = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->touchGestureCollection = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public function jinit_GameMotionGestureListener_1(dynamic $signed): this {
        $this->jinit_Object_0();
        $this->initFields_GameMotionGestureListener();
        $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->CONSTRUCTOR);
        $this->signed = $signed;
        return $this;
    }
    public function onEvent_1(dynamic $eventObject): void {
        \org\allbinary\logic\communication\log\ForcedLogUtil::log_2($this->commonStrings->NOT_IMPLEMENTED, $this);
    }
    public function onUpMotionGestureEvent_1(dynamic $ev): void {
        $this->onMotionGestureEvent_1($ev);
    }
    public function onDownMotionGestureEvent_1(dynamic $ev): void {
        $this->onMotionGestureEvent_1($ev);
    }
    public function onLeftMotionGestureEvent_1(dynamic $ev): void {
        $this->onMotionGestureEvent_1($ev);
    }
    public function onRightMotionGestureEvent_1(dynamic $ev): void {
        $this->onMotionGestureEvent_1($ev);
    }
    public function onDiagonalDownRightMotionGestureEvent_1(dynamic $ev): void {
        $this->onMotionGestureEvent_1($ev);
    }
    public function onDiagonalDownLeftMotionGestureEvent_1(dynamic $ev): void {
        $this->onMotionGestureEvent_1($ev);
    }
    public function onDiagonalUpRightMotionGestureEvent_1(dynamic $ev): void {
        $this->onMotionGestureEvent_1($ev);
    }
    public function onDiagonalUpLeftMotionGestureEvent_1(dynamic $ev): void {
        $this->onMotionGestureEvent_1($ev);
    }
    public function onPressedMotionGestureEvent_1(dynamic $ev): void {
        $this->touchGestureCollection->add_1($ev->getMotionGesture_0());
    }
    public function released_1(dynamic $ev): void {
        try {
            $this->touchGestureCollection->add_1($ev->getMotionGesture_0());
            $this->signed->onMotionGestureCompleted_1($this->touchGestureCollection);
            $this->touchGestureCollection->clear_0();
        } catch (\Throwable $jxN69852) {
            $jcN69852 = \JR::caught($jxN69852);
            if (($jcN69852 is \java\lang\Exception)) {
                $e = $jcN69852;
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->append_1($this->commonStrings->EXCEPTION_LABEL);
            $stringBuffer->append_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->toString_1($ev->getMotionGesture_0()));
            $this->logUtil->put_4($stringBuffer->toString_0(), $this, 'release', $e);
            } else {
                throw $jxN69852;
            }
        }
    }
    public function onScrolledMotionGestureEvent_1(dynamic $motionGestureEvent): void {
    }
    public function onMotionGestureEvent_1(dynamic $ev): void {
        try {
            $motionGestureInput = $ev->getMotionGesture_0();
            if ((\JR::same($motionGestureInput, \org\allbinary\input\motion\gesture\TouchMotionGestureFactory::getInstance_0()->PRESSED))) {
                $this->onPressedMotionGestureEvent_1($ev);
            } else if ((\JR::same($motionGestureInput, \org\allbinary\input\motion\gesture\TouchMotionGestureFactory::getInstance_0()->RELEASED))) {
                $this->released_1($ev);
            } else {
                $this->motionGestureCollection->add_1($motionGestureInput);
                $this->signed->onMotionGestureCompleted_1($this->motionGestureCollection);
                $this->motionGestureCollection->clear_0();
                $this->touchGestureCollection->clear_0();
            }
        } catch (\Throwable $jxN70321) {
            $jcN70321 = \JR::caught($jxN70321);
            if (($jcN70321 is \java\lang\Exception)) {
                $e = $jcN70321;
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->append_1($this->commonStrings->EXCEPTION_LABEL);
            $stringBuffer->append_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->toString_1($ev->getMotionGesture_0()));
            $this->logUtil->put_4($stringBuffer->toString_0(), $this, 'onMotionGestureEvent', $e);
            } else {
                throw $jxN70321;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_GameMotionGestureListener(): void {
    \org\allbinary\input\motion\gesture\observer\GameMotionGestureListener::jclinit();
}

