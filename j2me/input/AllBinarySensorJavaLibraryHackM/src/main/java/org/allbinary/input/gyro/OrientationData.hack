// Generated Code Do Not Modify
namespace org\allbinary\input\gyro;

class OrientationData extends \java\lang\Object_ {
    public dynamic $ORIENTATION_SENSOR_INPUT = null;
    public dynamic $ORIENTATION_TYPE = null;
    public static bool $jci_OrientationData = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_OrientationData) {
            return;
        }
        self::$jci_OrientationData = true;
        self::$SINGLETON = (new \org\allbinary\input\gyro\OrientationData())->jinit_OrientationData_0();
    }

    public function initFields_OrientationData(): this {
        $this->ORIENTATION_SENSOR_INPUT = 'Orientation Sensor Input';
        $this->ORIENTATION_TYPE = 'Orientation Type';
        return $this;
    }
    public function jinit_OrientationData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OrientationData();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
}

<<__DynamicallyCallable>>
function jclinit_OrientationData(): void {
    \org\allbinary\input\gyro\OrientationData::jclinit();
}

