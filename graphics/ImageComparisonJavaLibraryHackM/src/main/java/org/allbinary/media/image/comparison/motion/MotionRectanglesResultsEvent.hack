// Generated Code Do Not Modify
namespace org\allbinary\media\image\comparison\motion;

class MotionRectanglesResultsEvent extends \org\allbinary\logic\util\event\AllBinaryEventObject {
    public dynamic $frame = null;
    public dynamic $motionRectangles = null;
    public static bool $jci_MotionRectanglesResultsEvent = false;

    public static function jclinit(): void {
        if (self::$jci_MotionRectanglesResultsEvent) {
            return;
        }
        self::$jci_MotionRectanglesResultsEvent = true;
    }

    public function initFields_MotionRectanglesResultsEvent(): this {
        return $this;
    }
    public function jinit_MotionRectanglesResultsEvent_3(dynamic $anyType, dynamic $frame, dynamic $motionRectangles): this {
        $this->jinit_AllBinaryEventObject_1($anyType);
        $this->initFields_MotionRectanglesResultsEvent();
        $this->frame = $frame;
        $this->setMotionRectangles_1($motionRectangles);
        return $this;
    }
    public function getMotionRectangles_0(): dynamic {
        return $this->motionRectangles;
    }
    public function setMotionRectangles_1(dynamic $motionRectangles): void {
        $this->motionRectangles = $motionRectangles;
    }
    public function getFrame_0(): dynamic {
        return $this->frame;
    }
}

<<__DynamicallyCallable>>
function jclinit_MotionRectanglesResultsEvent(): void {
    \org\allbinary\media\image\comparison\motion\MotionRectanglesResultsEvent::jclinit();
}

