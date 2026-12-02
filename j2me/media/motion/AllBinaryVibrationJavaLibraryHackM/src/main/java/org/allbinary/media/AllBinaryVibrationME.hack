// Generated Code Do Not Modify
namespace org\allbinary\media;

class AllBinaryVibrationME extends \java\lang\Object_ {
    public static bool $jci_AllBinaryVibrationME = false;

    public static function jclinit(): void {
        if (self::$jci_AllBinaryVibrationME) {
            return;
        }
        self::$jci_AllBinaryVibrationME = true;
    }

    public function initFields_AllBinaryVibrationME(): this {
        return $this;
    }

    public function jinit_AllBinaryVibrationME_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AllBinaryVibrationME();
        return $this;
    }
    public function vibrate_3(int $duration, int $type, int $volume): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_AllBinaryVibrationME(): void {
    \org\allbinary\media\AllBinaryVibrationME::jclinit();
}

