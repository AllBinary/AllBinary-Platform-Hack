// Generated Code Do Not Modify
namespace org\allbinary\input\motion;

class CompleteMotionGestureInputToGameMotionGestureInput extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_CompleteMotionGestureInputToGameMotionGestureInput = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_CompleteMotionGestureInputToGameMotionGestureInput) {
            return;
        }
        self::$jci_CompleteMotionGestureInputToGameMotionGestureInput = true;
        self::$instance = (new \org\allbinary\input\motion\CompleteMotionGestureInputToGameMotionGestureInput())->jinit_CompleteMotionGestureInputToGameMotionGestureInput_0();
    }

    public function initFields_CompleteMotionGestureInputToGameMotionGestureInput(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }

    public function jinit_CompleteMotionGestureInputToGameMotionGestureInput_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CompleteMotionGestureInputToGameMotionGestureInput();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function init_0(): void {
        $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        try {
            \org\allbinary\logic\communication\log\PreLogUtil::put_3('Compound Motion Gestures', $this, $commonStrings->INIT);
            $motionGestureConfiguration = \org\allbinary\input\motion\gesture\configuration\MotionGestureConfigurationFactory::getInstance_0();
            $touchMotionGestureFactory = \org\allbinary\input\motion\gesture\TouchMotionGestureFactory::getInstance_0();
            $list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $list->add_1($touchMotionGestureFactory->DIAGONAL_DOWN_LEFT);
            $motionGestureConfiguration->addMotionGestureAction_2($list, \org\allbinary\input\motion\touch\action\DiagonalDownLeftTouchInputToGameKeyEventAction::getInstance_0());
            $list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $list->add_1($touchMotionGestureFactory->DIAGONAL_DOWN_RIGHT);
            $motionGestureConfiguration->addMotionGestureAction_2($list, \org\allbinary\input\motion\touch\action\DiagonalDownRightTouchInputToGameKeyEventAction::getInstance_0());
            $list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $list->add_1($touchMotionGestureFactory->DIAGONAL_UP_LEFT);
            $motionGestureConfiguration->addMotionGestureAction_2($list, \org\allbinary\input\motion\touch\action\DiagonalUpLeftTouchInputToGameKeyEventAction::getInstance_0());
            $list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $list->add_1($touchMotionGestureFactory->DIAGONAL_UP_RIGHT);
            $motionGestureConfiguration->addMotionGestureAction_2($list, \org\allbinary\input\motion\touch\action\DiagonalUpRightTouchInputToGameKeyEventAction::getInstance_0());
            $list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $list->add_1($touchMotionGestureFactory->LEFT);
            $motionGestureConfiguration->addMotionGestureAction_2($list, \org\allbinary\input\motion\touch\action\LeftTouchInputToGameKeyEventAction::getInstance_0());
            $list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $list->add_1($touchMotionGestureFactory->RIGHT);
            $motionGestureConfiguration->addMotionGestureAction_2($list, \org\allbinary\input\motion\touch\action\RightTouchInputToGameKeyEventAction::getInstance_0());
            $list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $list->add_1($touchMotionGestureFactory->DOWN);
            $motionGestureConfiguration->addMotionGestureAction_2($list, \org\allbinary\input\motion\touch\action\DownTouchInputToGameKeyEventAction::getInstance_0());
            $list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $list->add_1($touchMotionGestureFactory->UP);
            $motionGestureConfiguration->addMotionGestureAction_2($list, \org\allbinary\input\motion\touch\action\UpTouchInputToGameKeyEventAction::getInstance_0());
            $list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $list->add_1($touchMotionGestureFactory->RELEASED);
            $motionGestureConfiguration->addMotionGestureAction_2($list, \org\allbinary\input\motion\touch\action\ReleaseTouchInputToGameKeyEventAction::getInstance_0());
        } catch (\Throwable $jxN69680) {
            $jcN69680 = \JR::caught($jxN69680);
            if (($jcN69680 is \java\lang\Exception)) {
                $e = $jcN69680;
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->INIT, $e);
            } else {
                throw $jxN69680;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_CompleteMotionGestureInputToGameMotionGestureInput(): void {
    \org\allbinary\input\motion\CompleteMotionGestureInputToGameMotionGestureInput::jclinit();
}

