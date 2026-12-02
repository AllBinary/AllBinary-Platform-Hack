// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles\vbo;

class TextureAttributePointerVBOOpenGLProcessor extends \org\allbinary\graphics\threed\min3d\renderer\processor\ObjectThreedOpenGLProcessor {
    public static bool $jci_TextureAttributePointerVBOOpenGLProcessor = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TextureAttributePointerVBOOpenGLProcessor) {
            return;
        }
        self::$jci_TextureAttributePointerVBOOpenGLProcessor = true;
        self::$instance = (new \org\allbinary\graphics\opengles\vbo\TextureAttributePointerVBOOpenGLProcessor())->jinit_TextureAttributePointerVBOOpenGLProcessor_0();
    }

    public function initFields_TextureAttributePointerVBOOpenGLProcessor(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_TextureAttributePointerVBOOpenGLProcessor_0(): this {
        $this->jinit_ObjectThreedOpenGLProcessor_0();
        $this->initFields_TextureAttributePointerVBOOpenGLProcessor();
        return $this;
    }
    public function process_2(dynamic $gl, dynamic $anyType): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_TextureAttributePointerVBOOpenGLProcessor(): void {
    \org\allbinary\graphics\opengles\vbo\TextureAttributePointerVBOOpenGLProcessor::jclinit();
}

