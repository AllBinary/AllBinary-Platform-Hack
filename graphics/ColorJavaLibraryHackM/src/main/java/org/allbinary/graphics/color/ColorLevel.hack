// Generated Code Do Not Modify
namespace org\allbinary\graphics\color;

class ColorLevel extends \java\lang\Object_ {
    public static bool $jci_ColorLevel = false;
    public static int $COLOR_MASK = 0x00FFFFFF;
    public static int $MIN = 0x44;
    public static int $AVG = 0x77;
    public static int $LIGHT = 0xAA;
    public static int $HIGH = 0xEE;

    public static function jclinit(): void {
        if (self::$jci_ColorLevel) {
            return;
        }
        self::$jci_ColorLevel = true;
    }

    public function initFields_ColorLevel(): this {
        return $this;
    }
    public function jinit_ColorLevel_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ColorLevel();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_ColorLevel(): void {
    \org\allbinary\graphics\color\ColorLevel::jclinit();
}

