// Generated Code Do Not Modify
namespace org\allbinary\input\motion\gesture\observer;

class MotionGestureEvent extends \org\allbinary\logic\util\event\AllBinaryEventObject {
    public dynamic $motionGesture = null;
    public int $id = 0;
    public dynamic $previousPoint = null;
    public dynamic $currentPoint = null;
    public dynamic $commonLabels = null;
    public static bool $jci_MotionGestureEvent = false;
    public static dynamic $PREVIOUS = ' Previous: ';
    public static dynamic $HASHCODE = ' hashcode: ';

    public static function jclinit(): void {
        if (self::$jci_MotionGestureEvent) {
            return;
        }
        self::$jci_MotionGestureEvent = true;
    }

    public function initFields_MotionGestureEvent(): this {
        $this->motionGesture = \org\allbinary\input\motion\gesture\TouchMotionGestureFactory::getInstance_0()->NO_MOTION;
        $this->previousPoint = \org\allbinary\graphics\PointFactory::getInstance_0()->ZERO_ZERO;
        $this->currentPoint = \org\allbinary\graphics\PointFactory::getInstance_0()->ZERO_ZERO;
        $this->commonLabels = \org\allbinary\string\CommonLabels::getInstance_0();
        return $this;
    }
    public function jinit_MotionGestureEvent_3(dynamic $source, int $id, dynamic $motionGesture): this {
        $this->jinit_AllBinaryEventObject_1($source);
        $this->initFields_MotionGestureEvent();
        $this->id = $id;
        $this->setMotionGesture_1($motionGesture);
        return $this;
    }
    public function getMotionGesture_0(): dynamic {
        return $this->motionGesture;
    }
    public function setMotionGesture_1(dynamic $motionGesture): void {
        $this->motionGesture = $motionGesture;
    }
    public function getPreviousPoint_0(): dynamic {
        return $this->previousPoint;
    }
    public function setPreviousPoint_1(dynamic $previousPoint): void {
        $this->previousPoint = $previousPoint;
    }
    public function getCurrentPoint_0(): dynamic {
        return $this->currentPoint;
    }
    public function setCurrentPoint_1(dynamic $currentPoint): void {
        $this->currentPoint = $currentPoint;
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        $stringBuffer->append_1($stringUtil->toString_1($this->motionGesture));
        $stringBuffer->append_1($this->commonLabels->CURRENT);
        $stringBuffer->append_1($stringUtil->toString_1($this->currentPoint));
        $stringBuffer->append_1(self::$PREVIOUS);
        $stringBuffer->append_1($stringUtil->toString_1($this->previousPoint));
        $stringBuffer->append_1(self::$HASHCODE);
        $stringBuffer->appendint_1(\org\allbinary\TsUtil::getInstance_0()->hashCode_1($this));
        return $stringBuffer->toString_0();
    }
    public function getId_0(): int {
        return $this->id;
    }
}

<<__DynamicallyCallable>>
function jclinit_MotionGestureEvent(): void {
    \org\allbinary\input\motion\gesture\observer\MotionGestureEvent::jclinit();
}

