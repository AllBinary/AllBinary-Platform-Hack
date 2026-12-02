// Generated Code Do Not Modify
namespace org\allbinary\input;

class AllBinarySensorManager extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $ORIENTATION_SENSOR_INPUT = null;
    public dynamic $ORIENTATION_TYPE = null;
    public dynamic $list = null;
    public static bool $jci_AllBinarySensorManager = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_AllBinarySensorManager) {
            return;
        }
        self::$jci_AllBinarySensorManager = true;
        self::$instance = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_AllBinarySensorManager(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->ORIENTATION_SENSOR_INPUT = 'Orientation Sensor Input';
        $this->ORIENTATION_TYPE = 'Orientation Type';
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        if ((\JR::same(self::$instance, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$instance = (new \org\allbinary\input\AllBinarySensorManager())->jinit_AllBinarySensorManager_0();
        }
        return self::$instance;
    }
    public function jinit_AllBinarySensorManager_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AllBinarySensorManager();
        try {
            \org\allbinary\input\gyro\GyroSensorFactory::init_0();
            \org\allbinary\input\accelerometer\AccelerometerSensorFactory::init_0();
        } catch (\Throwable $jxN68875) {
            $jcN68875 = \JR::caught($jxN68875);
            if (($jcN68875 is \java\lang\Exception)) {
                $e = $jcN68875;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->CONSTRUCTOR, $e);
            } else {
                throw $jxN68875;
            }
        }
        return $this;
    }
    public function init_0(): void {
    }
    public function getSensorNamesList_0(): dynamic {
        return $this->list;
    }
    public function shutdown_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_AllBinarySensorManager(): void {
    \org\allbinary\input\AllBinarySensorManager::jclinit();
}

