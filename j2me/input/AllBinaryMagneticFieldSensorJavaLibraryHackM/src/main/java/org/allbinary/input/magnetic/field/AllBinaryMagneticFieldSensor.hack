// Generated Code Do Not Modify
namespace org\allbinary\input\magnetic\field;

class AllBinaryMagneticFieldSensor extends \org\allbinary\input\AllBinarySensor {
    public static bool $jci_AllBinaryMagneticFieldSensor = false;

    public static function jclinit(): void {
        if (self::$jci_AllBinaryMagneticFieldSensor) {
            return;
        }
        self::$jci_AllBinaryMagneticFieldSensor = true;
    }

    public function initFields_AllBinaryMagneticFieldSensor(): this {
        return $this;
    }
    public function jinit_AllBinaryMagneticFieldSensor_0(): this {
        $this->jinit_AllBinarySensor_0();
        $this->initFields_AllBinaryMagneticFieldSensor();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_AllBinaryMagneticFieldSensor(): void {
    \org\allbinary\input\magnetic\field\AllBinaryMagneticFieldSensor::jclinit();
}

