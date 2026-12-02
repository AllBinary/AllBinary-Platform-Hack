// Generated Code Do Not Modify
namespace org\allbinary\game\configuration\feature;

class SensorFeatureFactory extends \java\lang\Object_ {
    public dynamic $NO_ORIENTATION = null;
    public dynamic $ORIENTATION_SENSORS = null;
    public dynamic $SIMULATED_ORIENTATION_SENSORS = null;
    public dynamic $YAW = null;
    public dynamic $YAW_MINUS_RIGHT_PLUS_LEFT = null;
    public dynamic $YAW_MINUS_LEFT_PLUS_RIGHT = null;
    public dynamic $PITCH = null;
    public dynamic $ROLL = null;
    public static bool $jci_SensorFeatureFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_SensorFeatureFactory) {
            return;
        }
        self::$jci_SensorFeatureFactory = true;
        self::$instance = (new \org\allbinary\game\configuration\feature\SensorFeatureFactory())->jinit_SensorFeatureFactory_0();
    }

    public function initFields_SensorFeatureFactory(): this {
        $this->NO_ORIENTATION = (new \org\allbinary\game\configuration\feature\SensorFeature())->jinit_SensorFeature_1('No Orientation');
        $this->ORIENTATION_SENSORS = (new \org\allbinary\game\configuration\feature\SensorFeature())->jinit_SensorFeature_1('Orientation Sensors');
        $this->SIMULATED_ORIENTATION_SENSORS = (new \org\allbinary\game\configuration\feature\SensorFeature())->jinit_SensorFeature_1('Simulated Orientation Sensors');
        $this->YAW = (new \org\allbinary\game\configuration\feature\SensorFeature())->jinit_SensorFeature_1('Yaw');
        $this->YAW_MINUS_RIGHT_PLUS_LEFT = (new \org\allbinary\game\configuration\feature\SensorFeature())->jinit_SensorFeature_1('Yaw -Right +Left');
        $this->YAW_MINUS_LEFT_PLUS_RIGHT = (new \org\allbinary\game\configuration\feature\SensorFeature())->jinit_SensorFeature_1('Yaw -Left +Right ');
        $this->PITCH = (new \org\allbinary\game\configuration\feature\SensorFeature())->jinit_SensorFeature_1('Pitch');
        $this->ROLL = (new \org\allbinary\game\configuration\feature\SensorFeature())->jinit_SensorFeature_1('Roll');
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_SensorFeatureFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_SensorFeatureFactory();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_SensorFeatureFactory(): void {
    \org\allbinary\game\configuration\feature\SensorFeatureFactory::jclinit();
}

