// Generated Code Do Not Modify
namespace org\allbinary\android\api5;

class ActivityFractureUtilAPI5 extends \org\allbinary\android\api1\ActivityFractureUtilAPI1 {
    public dynamic $FEATURE_TOUCHSCREEN_MULTITOUCH = null;
    public dynamic $FEATURE_TOUCHSCREEN = null;
    public dynamic $FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT = null;
    public static bool $jci_ActivityFractureUtilAPI5 = false;
    public static dynamic $instance5 = null;

    public static function jclinit(): void {
        if (self::$jci_ActivityFractureUtilAPI5) {
            return;
        }
        self::$jci_ActivityFractureUtilAPI5 = true;
        self::$instance5 = (new \org\allbinary\android\api5\ActivityFractureUtilAPI5())->jinit_ActivityFractureUtilAPI5_0();
    }

    public function initFields_ActivityFractureUtilAPI5(): this {
        $this->FEATURE_TOUCHSCREEN_MULTITOUCH = 'android.hardware.touchscreen.multitouch';
        $this->FEATURE_TOUCHSCREEN = 'android.hardware.touchscreen';
        $this->FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT = 'android.hardware.touchscreen.multitouch.distinct';
        return $this;
    }

    public function jinit_ActivityFractureUtilAPI5_0(): this {
        $this->jinit_ActivityFractureUtilAPI1_0();
        $this->initFields_ActivityFractureUtilAPI5();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance5;
    }
    public function process_1(dynamic $activity): void {
        $touchScreenFactory = \org\allbinary\input\motion\button\TouchScreenFactory::getInstance_0();
        $touchScreenTypeFactory = \org\allbinary\input\motion\button\TouchScreenTypeFactory::getInstance_0();
        $touchScreenFactory->setTouch_1($this->isTouch_1($activity));
        $touchScreenFactory->setMultiTouch_1($this->isMultiTouch_1($activity));
        $touchScreenFactory->setMultiTouchDistinct_1($this->isMultiTouchDistinct_1($activity));
        $touchScreenTypeFactory->update_1($activity);
        $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        \org\allbinary\logic\communication\log\PreLogUtil::put_3($touchScreenFactory->toString_0(), $this, $commonStrings->PROCESS);
    }
    public function isTouch_1(dynamic $activity): bool {
        return $this->isFeature_2($activity, $this->FEATURE_TOUCHSCREEN);
    }
    public function isMultiTouch_1(dynamic $activity): bool {
        return $this->isFeature_2($activity, $this->FEATURE_TOUCHSCREEN_MULTITOUCH);
    }
    public function isMultiTouchDistinct_1(dynamic $activity): bool {
        return $this->isFeature_2($activity, $this->FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT);
    }
    public function isFeature_2(dynamic $activity, dynamic $property): bool {
        return $activity->getPackageManager_0()->hasSystemFeature_1($property);
    }
}

<<__DynamicallyCallable>>
function jclinit_ActivityFractureUtilAPI5(): void {
    \org\allbinary\android\api5\ActivityFractureUtilAPI5::jclinit();
}

