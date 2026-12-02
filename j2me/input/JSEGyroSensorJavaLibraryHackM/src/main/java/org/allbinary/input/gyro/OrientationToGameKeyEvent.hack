// Generated Code Do Not Modify
namespace org\allbinary\input\gyro;

class OrientationToGameKeyEvent extends \java\lang\Object_ {
    public dynamic $allBinaryGyroSensor = null;
    public int $MIN = 0;
    public static bool $jci_OrientationToGameKeyEvent = false;

    public static function jclinit(): void {
        if (self::$jci_OrientationToGameKeyEvent) {
            return;
        }
        self::$jci_OrientationToGameKeyEvent = true;
    }

    public function initFields_OrientationToGameKeyEvent(): this {
        $this->MIN = 15;
        return $this;
    }
    public function jinit_OrientationToGameKeyEvent_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OrientationToGameKeyEvent();
        if (\org\allbinary\game\configuration\feature\Features::getInstance_0()->isFeature_1(\org\allbinary\game\configuration\feature\SensorFeatureFactory::getInstance_0()->NO_ORIENTATION)) {
            $this->allBinaryGyroSensor = (new \org\allbinary\input\gyro\NoGyroSensor())->jinit_NoGyroSensor_0();
        } else {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Not Such Feature'));
        }
        return $this;
    }
    public function setAllBinaryGyroSensor_1(dynamic $allBinaryGyroSensor): void {
        $this->allBinaryGyroSensor = $allBinaryGyroSensor;
    }
    public function getAllBinaryGyroSensor_0(): dynamic {
        return $this->allBinaryGyroSensor;
    }
    public function process_0(): void {
    }
    public function updateGameKeyEvents_4(dynamic $orientation, int $yaw, int $pitch, int $roll): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_OrientationToGameKeyEvent(): void {
    \org\allbinary\input\gyro\OrientationToGameKeyEvent::jclinit();
}

