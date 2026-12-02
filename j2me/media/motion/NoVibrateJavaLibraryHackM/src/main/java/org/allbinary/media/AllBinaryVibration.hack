// Generated Code Do Not Modify
namespace org\allbinary\media;

class AllBinaryVibration extends \org\allbinary\media\AllBinaryVibrationME {
    public static bool $jci_AllBinaryVibration = false;
    public static dynamic $VIBRATION = null;

    public static function jclinit(): void {
        if (self::$jci_AllBinaryVibration) {
            return;
        }
        self::$jci_AllBinaryVibration = true;
        self::$VIBRATION = \org\allbinary\media\AllBinaryNoVibration::$NO_VIBRATION;
    }

    public function initFields_AllBinaryVibration(): this {
        return $this;
    }
    public function jinit_AllBinaryVibration_0(): this {
        $this->jinit_AllBinaryVibrationME_0();
        $this->initFields_AllBinaryVibration();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$VIBRATION;
    }
    public static function init_0(): void {
        if ((\JV::intValue_0(\org\allbinary\game\configuration\GameConfigurationCentral::getInstance_0()->VIBRATION->getValue_0()) == 0)) {
            self::$VIBRATION = \org\allbinary\media\AllBinaryNoVibration::$NO_VIBRATION;
        } else {
            self::$VIBRATION = (new \org\allbinary\media\AllBinaryVibration())->jinit_AllBinaryVibration_0();
        }
    }
    public function vibrate_3(int $duration, int $type, int $volume): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_AllBinaryVibration(): void {
    \org\allbinary\media\AllBinaryVibration::jclinit();
}

