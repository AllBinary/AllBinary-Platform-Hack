// Generated Code Do Not Modify
namespace org\allbinary\input\media\image\capture;

class ScreenScavangerRobot extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public static bool $jci_ScreenScavangerRobot = false;

    public static function jclinit(): void {
        if (self::$jci_ScreenScavangerRobot) {
            return;
        }
        self::$jci_ScreenScavangerRobot = true;
    }

    public function initFields_ScreenScavangerRobot(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_ScreenScavangerRobot_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ScreenScavangerRobot();
        return $this;
    }
    public function getScreenAsBufferedImages_0(): dynamic {
        $this->logUtil->putF_3($this->commonStrings->START, $this, 'getScreenAsBufferedImages');
        $dimScreenSize = \java\awt\Toolkit::getDefaultToolkit_0()->getScreenSize_0();
        $rectScreenSize = (new \java\awt\Rectangle())->jinit_Rectangle_1($dimScreenSize);
        $robotHashtable = \org\allbinary\input\automation\robot\InputRobotFactory::getInstance_0()->get_0();
        $bufferedImageArray = \JR::newArray(1, null);
        $index = 0;
        $inputRobotInterface = $robotHashtable->get_1('Java Robot');
        $bufferedImageArray->a[$index] = $inputRobotInterface->createScreenCapture_1($rectScreenSize);
        $this->logUtil->putF_3('Finish', $this, 'getScreenAsBufferedImages');
        return $bufferedImageArray;
    }
}

<<__DynamicallyCallable>>
function jclinit_ScreenScavangerRobot(): void {
    \org\allbinary\input\media\image\capture\ScreenScavangerRobot::jclinit();
}

