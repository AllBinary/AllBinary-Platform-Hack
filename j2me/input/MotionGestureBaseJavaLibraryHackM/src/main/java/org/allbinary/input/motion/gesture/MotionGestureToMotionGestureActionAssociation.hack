// Generated Code Do Not Modify
namespace org\allbinary\input\motion\gesture;

class MotionGestureToMotionGestureActionAssociation extends \java\lang\Object_ {
    public dynamic $list = null;
    public dynamic $motionGestureAction = null;
    public static bool $jci_MotionGestureToMotionGestureActionAssociation = false;

    public static function jclinit(): void {
        if (self::$jci_MotionGestureToMotionGestureActionAssociation) {
            return;
        }
        self::$jci_MotionGestureToMotionGestureActionAssociation = true;
    }

    public function initFields_MotionGestureToMotionGestureActionAssociation(): this {
        return $this;
    }
    public function jinit_MotionGestureToMotionGestureActionAssociation_2(dynamic $list, dynamic $commandAction): this {
        $this->jinit_Object_0();
        $this->initFields_MotionGestureToMotionGestureActionAssociation();
        $this->list = $list;
        $this->motionGestureAction = $commandAction;
        return $this;
    }
    public function getMotionGesture_0(): dynamic {
        return $this->list;
    }
    public function setMotionGestures_1(dynamic $list): void {
        $this->list = $list;
    }
    public function getCommandAction_0(): dynamic {
        return $this->motionGestureAction;
    }
    public function setMotionGestureAction_1(dynamic $commandAction): void {
        $this->motionGestureAction = $commandAction;
    }
    public function isMotionGestureArrayEquals_1(dynamic $aList): bool {
        $size = $aList->size_0();
        if (($this->list->size_0() != $size)) {
            return false;
        }
        $i = \JR::i32($size - 1);
        for (; ($i >= 0); $i = \JR::i32($i - 1)) {
            if ((!\JR::same($aList->objectArray->a[$i], $this->list->objectArray->a[$i]))) {
                return false;
            }
        }
        return true;
    }
}

<<__DynamicallyCallable>>
function jclinit_MotionGestureToMotionGestureActionAssociation(): void {
    \org\allbinary\input\motion\gesture\MotionGestureToMotionGestureActionAssociation::jclinit();
}

