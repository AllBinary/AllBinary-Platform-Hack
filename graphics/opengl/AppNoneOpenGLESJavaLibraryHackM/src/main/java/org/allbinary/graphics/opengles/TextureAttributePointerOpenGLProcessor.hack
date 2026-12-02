// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles;

class TextureAttributePointerOpenGLProcessor extends \org\allbinary\graphics\threed\min3d\renderer\processor\ObjectThreedOpenGLProcessor {
    public static bool $jci_TextureAttributePointerOpenGLProcessor = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TextureAttributePointerOpenGLProcessor) {
            return;
        }
        self::$jci_TextureAttributePointerOpenGLProcessor = true;
        self::$instance = (new \org\allbinary\graphics\opengles\TextureAttributePointerOpenGLProcessor())->jinit_TextureAttributePointerOpenGLProcessor_0();
    }

    public function initFields_TextureAttributePointerOpenGLProcessor(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_TextureAttributePointerOpenGLProcessor_0(): this {
        $this->jinit_ObjectThreedOpenGLProcessor_0();
        $this->initFields_TextureAttributePointerOpenGLProcessor();
        return $this;
    }
    public function process_2(dynamic $gl, dynamic $anyType): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_TextureAttributePointerOpenGLProcessor(): void {
    \org\allbinary\graphics\opengles\TextureAttributePointerOpenGLProcessor::jclinit();
}

