// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles;

class OpenGLVUtilBase extends \java\lang\Object_ {
    public static bool $jci_OpenGLVUtilBase = false;

    public static function jclinit(): void {
        if (self::$jci_OpenGLVUtilBase) {
            return;
        }
        self::$jci_OpenGLVUtilBase = true;
    }

    public function initFields_OpenGLVUtilBase(): this {
        return $this;
    }

    public function jinit_OpenGLVUtilBase_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OpenGLVUtilBase();
        return $this;
    }
    public function glTexEnvix_4(dynamic $gl, int $target, int $pname, int $param): void {
    }
    public function glTexParameterix_4(dynamic $gl, int $target, int $pname, int $param): void {
    }
    public function glGenerateMipmap_4(dynamic $gl, int $textureId, int $target, bool $generateMipMap): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLVUtilBase(): void {
    \org\allbinary\graphics\opengles\OpenGLVUtilBase::jclinit();
}

