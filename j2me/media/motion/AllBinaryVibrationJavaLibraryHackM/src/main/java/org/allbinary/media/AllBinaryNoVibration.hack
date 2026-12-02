// Generated Code Do Not Modify
namespace org\allbinary\media;

class AllBinaryNoVibration extends \org\allbinary\media\AllBinaryVibrationME {
    public static bool $jci_AllBinaryNoVibration = false;
    public static dynamic $NO_VIBRATION = null;

    public static function jclinit(): void {
        if (self::$jci_AllBinaryNoVibration) {
            return;
        }
        self::$jci_AllBinaryNoVibration = true;
        self::$NO_VIBRATION = (new \org\allbinary\media\AllBinaryNoVibration())->jinit_AllBinaryNoVibration_0();
    }

    public function initFields_AllBinaryNoVibration(): this {
        return $this;
    }

    public function jinit_AllBinaryNoVibration_0(): this {
        $this->jinit_AllBinaryVibrationME_0();
        $this->initFields_AllBinaryNoVibration();
        return $this;
    }
    public function vibrate_3(int $duration, int $type, int $volume): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_AllBinaryNoVibration(): void {
    \org\allbinary\media\AllBinaryNoVibration::jclinit();
}

