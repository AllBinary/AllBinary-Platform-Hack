// Generated Code Do Not Modify
namespace org\allbinary\graphics\font;

class FontDebugBase extends \java\lang\Object_ {
    public dynamic $SET_FONT = null;
    public static bool $jci_FontDebugBase = false;
    public static dynamic $instanceBase = null;

    public static function jclinit(): void {
        if (self::$jci_FontDebugBase) {
            return;
        }
        self::$jci_FontDebugBase = true;
        self::$instanceBase = (new \org\allbinary\graphics\font\FontDebugBase())->jinit_FontDebugBase_0();
    }

    public function initFields_FontDebugBase(): this {
        $this->SET_FONT = 'setFont';
        return $this;
    }

    public function jinit_FontDebugBase_0(): this {
        $this->jinit_Object_0();
        $this->initFields_FontDebugBase();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instanceBase;
    }
    public function debugMetrics_4(dynamic $currentFont, num $convertedTextSize, dynamic $displayMetrics, dynamic $stringBuffer): void {
    }
    public function debugDpi_2(int $densityDpi, dynamic $stringBuffer): void {
    }
    public function debugDimension_4(dynamic $currentFont, num $convertedTextSize, int $longestDimensionTotalPixels, dynamic $stringBuffer): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_FontDebugBase(): void {
    \org\allbinary\graphics\font\FontDebugBase::jclinit();
}

