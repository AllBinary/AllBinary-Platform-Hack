// Generated Code Do Not Modify
namespace org\allbinary\image\opengles;

class OpenGLImageUtilBase extends \java\lang\Object_ {
    public static bool $jci_OpenGLImageUtilBase = false;

    public static function jclinit(): void {
        if (self::$jci_OpenGLImageUtilBase) {
            return;
        }
        self::$jci_OpenGLImageUtilBase = true;
    }

    public function initFields_OpenGLImageUtilBase(): this {
        return $this;
    }

    public function jinit_OpenGLImageUtilBase_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OpenGLImageUtilBase();
        return $this;
    }
    public function paint_3(dynamic $alphaBitmap, dynamic $originalBitmap, int $index): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function paint_4(dynamic $colorBitmap, dynamic $originalBitmap, int $alpha, dynamic $basicColor): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function createImage_1(dynamic $name): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function createImageFromInputStream_1(dynamic $inputStream): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLImageUtilBase(): void {
    \org\allbinary\image\opengles\OpenGLImageUtilBase::jclinit();
}

