// Generated Code Do Not Modify
namespace org\allbinary\input\automation;

class AbstractInputRobot extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $helpSet = null;
    public static bool $jci_AbstractInputRobot = false;

    public static function jclinit(): void {
        if (self::$jci_AbstractInputRobot) {
            return;
        }
        self::$jci_AbstractInputRobot = true;
    }

    public function initFields_AbstractInputRobot(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_AbstractInputRobot_1(dynamic $helpSet): this {
        $this->jinit_Object_0();
        $this->initFields_AbstractInputRobot();
        $this->setHelpSet_1($helpSet);
        return $this;
    }
    public function getHelpSet_0(): dynamic {
        return $this->helpSet;
    }
    public function mouseMove_1(dynamic $point): void {
        $this->mouseMove_2($point->x, $point->y);
        $this->logUtil->putF_3(((('Moved Mouse To: x: ' . ($point->x)) . ' y: ') . ($point->y)), $this, 'moveMouse');
    }
    public function mouseMoveToTarget_3(dynamic $rectangle, dynamic $x, dynamic $y): void {
        $point = \org\allbinary\input\automation\PointHelper::getCenterPoint_1($rectangle);
        $this->mouseMove_2(\JR::arith('PLUS', $point->x, $x), \JR::arith('PLUS', $point->y, $y));
        $this->logUtil->putF_3(((((('Moved Mouse To: x: ' . ($point->x)) . ' y: ') . ($point->y)) . ' in the middle of: ') . \JR::str($rectangle)), $this, 'moveMouseToTarget');
    }
    public function mouseMoveToTarget_1(dynamic $rectangle): void {
        $this->mouseMoveToTarget_3($rectangle, 0, 0);
    }
    public function mouseMove_2(dynamic $x, dynamic $y): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function setHelpSet_1(dynamic $helpSet): void {
        $this->helpSet = $helpSet;
    }
}

<<__DynamicallyCallable>>
function jclinit_AbstractInputRobot(): void {
    \org\allbinary\input\automation\AbstractInputRobot::jclinit();
}

