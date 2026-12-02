// Generated Code Do Not Modify
namespace org\allbinary\emulator\device;

class TrueTypeFontUtilBase extends \java\lang\Object_ {
    public static bool $jci_TrueTypeFontUtilBase = false;

    public static function jclinit(): void {
        if (self::$jci_TrueTypeFontUtilBase) {
            return;
        }
        self::$jci_TrueTypeFontUtilBase = true;
    }

    public function initFields_TrueTypeFontUtilBase(): this {
        return $this;
    }
    public function jinit_TrueTypeFontUtilBase_1(int $scale): this {
        $this->jinit_Object_0();
        $this->initFields_TrueTypeFontUtilBase();
        return $this;
    }
    public function getAsTextureSize_1(int $textureSize): int {
        return -1;
    }
    public function getCellSize_1(int $cellSize): int {
        return -1;
    }
}

<<__DynamicallyCallable>>
function jclinit_TrueTypeFontUtilBase(): void {
    \org\allbinary\emulator\device\TrueTypeFontUtilBase::jclinit();
}

