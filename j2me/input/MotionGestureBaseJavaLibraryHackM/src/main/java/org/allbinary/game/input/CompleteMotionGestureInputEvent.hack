// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class CompleteMotionGestureInputEvent extends \org\allbinary\logic\util\event\AllBinaryEventObject implements \org\allbinary\game\input\CompleteMotionGestureInputInterface {
    public dynamic $logUtil = null;
    public dynamic $name = null;
    public dynamic $motionGestureInput = null;
    public static bool $jci_CompleteMotionGestureInputEvent = false;

    public static function jclinit(): void {
        if (self::$jci_CompleteMotionGestureInputEvent) {
            return;
        }
        self::$jci_CompleteMotionGestureInputEvent = true;
    }

    public function initFields_CompleteMotionGestureInputEvent(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->name = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        $this->motionGestureInput = \org\allbinary\input\motion\gesture\TouchMotionGestureFactory::getInstance_0()->NO_MOTION;
        return $this;
    }
    public function jinit_CompleteMotionGestureInputEvent_2(dynamic $name, dynamic $motionGestureInput): this {
        $this->jinit_AllBinaryEventObject_1($motionGestureInput);
        $this->initFields_CompleteMotionGestureInputEvent();
        $this->setName_1($name);
        try {
            $this->setMotionGestureInput_1($motionGestureInput);
        } catch (\Throwable $jxN67968) {
            $jcN67968 = \JR::caught($jxN67968);
            if (($jcN67968 is \java\lang\Exception)) {
                $e = $jcN67968;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, 'InputToGameKeyEventAction', $e);
            } else {
                throw $jxN67968;
            }
        }
        return $this;
    }
    public function setName_1(dynamic $name): void {
        $this->name = $name;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
    public function setMotionGestureInput_1(dynamic $motionGestureInput): void {
        $this->motionGestureInput = $motionGestureInput;
    }
    public function getMotionGestureInput_0(): dynamic {
        return $this->motionGestureInput;
    }
}

<<__DynamicallyCallable>>
function jclinit_CompleteMotionGestureInputEvent(): void {
    \org\allbinary\game\input\CompleteMotionGestureInputEvent::jclinit();
}

