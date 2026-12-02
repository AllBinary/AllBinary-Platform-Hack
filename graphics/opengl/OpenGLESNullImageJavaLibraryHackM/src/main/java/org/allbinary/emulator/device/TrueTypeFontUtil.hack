// Generated Code Do Not Modify
namespace org\allbinary\emulator\device;

class TrueTypeFontUtil extends \org\allbinary\emulator\device\TrueTypeFontUtilBase {
    public dynamic $fontImage = null;
    public static bool $jci_TrueTypeFontUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TrueTypeFontUtil) {
            return;
        }
        self::$jci_TrueTypeFontUtil = true;
        self::$instance = (new \org\allbinary\emulator\device\TrueTypeFontUtil())->jinit_TrueTypeFontUtil_0();
    }

    public function initFields_TrueTypeFontUtil(): this {
        $this->fontImage = \org\allbinary\image\opengles\OpenGLESImage::$NULL_OPENGL_IMAGE;
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_TrueTypeFontUtil_0(): this {
        $this->jinit_TrueTypeFontUtilBase_1(1);
        $this->initFields_TrueTypeFontUtil();
        return $this;
    }
    public function getAsTextureSize_1(int $textureSize): int {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getCellSize_1(int $cellSize): int {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getFontBitmap_4(dynamic $filename, int $fontSize, int $cellSize, dynamic $basicColor): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function saveFontAtlasAsFile_0(): void {
    }
    public function getFontBitmapGL_4(dynamic $gl, dynamic $filename, int $cellSize, dynamic $basicColor): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getFontWidths_2(dynamic $filename, int $fontSize): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_TrueTypeFontUtil(): void {
    \org\allbinary\emulator\device\TrueTypeFontUtil::jclinit();
}

