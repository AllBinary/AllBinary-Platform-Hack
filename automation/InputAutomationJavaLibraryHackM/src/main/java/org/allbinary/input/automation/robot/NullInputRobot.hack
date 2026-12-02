// Generated Code Do Not Modify
namespace org\allbinary\input\automation\robot;

class NullInputRobot extends \org\allbinary\input\automation\AbstractInputRobot implements \org\allbinary\input\automation\robot\InputRobotInterface {
    public dynamic $logUtil = null;
    public static bool $jci_NullInputRobot = false;
    public static dynamic $LIBRARY_NAME = 'null';
    public static dynamic $NAME = 'NULL';

    public static function jclinit(): void {
        if (self::$jci_NullInputRobot) {
            return;
        }
        self::$jci_NullInputRobot = true;
    }

    public function initFields_NullInputRobot(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_NullInputRobot_0(): this {
        $this->jinit_AbstractInputRobot_1(null);
        $this->initFields_NullInputRobot();
        return $this;
    }
    public function getName_0(): dynamic {
        return self::$NAME;
    }
    public function getHelpSet_0(): dynamic {
        return null;
    }
    public function getMousePoint_0(): dynamic {
        return \org\allbinary\input\automation\PointFactory::getInstance_2(0, 0);
    }
    public function keyPress_1(dynamic $keycode): void {
        $this->logUtil->putF_3(('KeyCode: ' . \JR::str($keycode)), $this, 'keyPress');
    }
    public function keyRelease_1(dynamic $keycode): void {
        $this->logUtil->putF_3(('KeyCode: ' . \JR::str($keycode)), $this, 'keyRelease');
    }
    public function mouseMove_2(dynamic $x, dynamic $y): void {
        $this->logUtil->putF_3(((('X: ' . \JR::str($x)) . ' Y: ') . \JR::str($y)), $this, 'mouseMove');
    }
    public function mousePress_1(dynamic $buttons): void {
        $this->logUtil->putF_3(('Buttons: ' . \JR::str($buttons)), $this, 'mousePress');
    }
    public function mouseRelease_1(dynamic $buttons): void {
        $this->logUtil->putF_3(('Buttons: ' . \JR::str($buttons)), $this, 'mouseRelease');
    }
    public function createScreenCapture_1(dynamic $screenRect): dynamic {
        return null;
    }
    public function delay_1(dynamic $ms): void {
    }
    public function getAutoDelay_0(): dynamic {
        return -1;
    }
    public function getPixelColor_2(dynamic $x, dynamic $y): dynamic {
        return null;
    }
    public function isAutoWaitForIdle_0(): bool {
        return false;
    }
    public function mouseWheel_1(dynamic $wheelAmt): void {
    }
    public function setAutoDelay_1(dynamic $ms): void {
    }
    public function setAutoWaitForIdle_1(bool $isOn): void {
    }
    public function toString_0(): dynamic {
        return 'DirectXWindowsInputRobot';
    }
    public function waitForIdle_0(): void {
    }
    public function mouseMove_1(dynamic $point): void {
        parent::mouseMove_1($point);
    }
    public function mouseMoveToTarget_1(dynamic $rectangle): void {
        parent::mouseMoveToTarget_1($rectangle);
    }
    public function mouseMoveToTarget_3(dynamic $rectangle, dynamic $x, dynamic $y): void {
        parent::mouseMoveToTarget_3($rectangle, $x, $y);
    }
}

<<__DynamicallyCallable>>
function jclinit_NullInputRobot(): void {
    \org\allbinary\input\automation\robot\NullInputRobot::jclinit();
}

