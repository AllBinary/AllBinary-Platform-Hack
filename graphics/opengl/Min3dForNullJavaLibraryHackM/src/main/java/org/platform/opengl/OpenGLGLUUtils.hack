// Generated Code Do Not Modify
namespace org\platform\opengl;

class OpenGLGLUUtils extends \java\lang\Object_ {
    public static bool $jci_OpenGLGLUUtils = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_OpenGLGLUUtils) {
            return;
        }
        self::$jci_OpenGLGLUUtils = true;
        self::$instance = (new \org\platform\opengl\OpenGLGLUUtils())->jinit_OpenGLGLUUtils_0();
    }

    public function initFields_OpenGLGLUUtils(): this {
        return $this;
    }

    public function jinit_OpenGLGLUUtils_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OpenGLGLUUtils();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function makeByteBuffer_2(dynamic $bmp, bool $flip): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function texImage2D_8_GL10_String_int_int_boolean_OpenGLESImage_int_boolean(dynamic $gl, dynamic $glVersion, int $target, int $level, bool $generateMipMap, dynamic $openGLESImage, int $border, bool $flip): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function texImage2D_8_GL10_String_int_int_boolean_OpenGLBitmap_int_boolean(dynamic $gl, dynamic $glVersion, int $target, int $level, bool $generateMipMap, dynamic $bitmap, int $border, bool $flip): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function texImage2D_8(dynamic $a1, dynamic $a2, int $a3, int $a4, bool $a5, dynamic $a6, int $a7, bool $a8): void {
        if ((\JR::isA($a1, 'GL10') || $a1 === null) && (\JR::isStr($a2) || $a2 === null) && \JR::isInt($a3) && \JR::isInt($a4) && \JR::isBool($a5) && (\JR::isA($a6, 'OpenGLESImage') || $a6 === null) && \JR::isInt($a7) && \JR::isBool($a8)) {
            $this->texImage2D_8_GL10_String_int_int_boolean_OpenGLESImage_int_boolean($a1, $a2, $a3, $a4, $a5, $a6, $a7, $a8); return;
        }
        if ((\JR::isA($a1, 'GL10') || $a1 === null) && (\JR::isStr($a2) || $a2 === null) && \JR::isInt($a3) && \JR::isInt($a4) && \JR::isBool($a5) && (\JR::isA($a6, 'OpenGLBitmap') || $a6 === null) && \JR::isInt($a7) && \JR::isBool($a8)) {
            $this->texImage2D_8_GL10_String_int_int_boolean_OpenGLBitmap_int_boolean($a1, $a2, $a3, $a4, $a5, $a6, $a7, $a8); return;
        }
        $this->texImage2D_8_GL10_String_int_int_boolean_OpenGLESImage_int_boolean($a1, $a2, $a3, $a4, $a5, $a6, $a7, $a8); return;
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLGLUUtils(): void {
    \org\platform\opengl\OpenGLGLUUtils::jclinit();
}

