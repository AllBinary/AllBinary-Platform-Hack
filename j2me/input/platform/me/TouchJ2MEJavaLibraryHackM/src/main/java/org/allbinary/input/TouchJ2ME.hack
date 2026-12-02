// Generated Code Do Not Modify
namespace org\allbinary\input;

class TouchJ2ME extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public int $DEVICE_ID = 0;
    public dynamic $motionRecognizer = null;
    public static bool $jci_TouchJ2ME = false;

    public static function jclinit(): void {
        if (self::$jci_TouchJ2ME) {
            return;
        }
        self::$jci_TouchJ2ME = true;
    }

    public function initFields_TouchJ2ME(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->DEVICE_ID = 0;
        $this->motionRecognizer = (new \org\allbinary\input\motion\AllMotionRecognizer())->jinit_AllMotionRecognizer_0();
        return $this;
    }
    public function jinit_TouchJ2ME_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TouchJ2ME();
        $motionGesturesHandler = $this->motionRecognizer->getMotionGestureRecognizer_0()->getMotionGesturesHandler_0();
        $motionGesturesHandler->addListenerInterface_1((new \org\allbinary\input\motion\gesture\observer\GameMotionGestureListener())->jinit_GameMotionGestureListener_1(\org\allbinary\input\motion\gesture\observer\MotionGestureReceiveInterfaceFactory::getInstance_0()));
        return $this;
    }
    public function pointerDragged_2(int $x, int $y): void {
        try {
            $this->motionRecognizer->processDraggedMotionEvent_4($x, $y, $this->DEVICE_ID, 0);
        } catch (\Throwable $jxN68610) {
            $jcN68610 = \JR::caught($jxN68610);
            if (($jcN68610 is \java\lang\Exception)) {
                $e = $jcN68610;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, 'pointerDragged', $e);
            } else {
                throw $jxN68610;
            }
        }
    }
    public function pointerPressed_2(int $x, int $y): void {
        try {
            $this->motionRecognizer->processStartMotionEvent_4($x, $y, $this->DEVICE_ID, 0);
        } catch (\Throwable $jxN68868) {
            $jcN68868 = \JR::caught($jxN68868);
            if (($jcN68868 is \java\lang\Exception)) {
                $e = $jcN68868;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, 'pointerPressed', $e);
            } else {
                throw $jxN68868;
            }
        }
    }
    public function pointerReleased_2(int $x, int $y): void {
        try {
            $this->motionRecognizer->processEndMotionEvent_4($x, $y, $this->DEVICE_ID, 0);
        } catch (\Throwable $jxN69126) {
            $jcN69126 = \JR::caught($jxN69126);
            if (($jcN69126 is \java\lang\Exception)) {
                $e = $jcN69126;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, 'pointerReleased', $e);
            } else {
                throw $jxN69126;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_TouchJ2ME(): void {
    \org\allbinary\input\TouchJ2ME::jclinit();
}

