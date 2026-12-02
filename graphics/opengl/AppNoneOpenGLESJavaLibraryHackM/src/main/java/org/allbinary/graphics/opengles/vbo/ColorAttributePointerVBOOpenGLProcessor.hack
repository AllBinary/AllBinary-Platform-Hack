// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles\vbo;

class ColorAttributePointerVBOOpenGLProcessor extends \org\allbinary\graphics\threed\min3d\renderer\processor\ObjectThreedOpenGLProcessor {
    public static bool $jci_ColorAttributePointerVBOOpenGLProcessor = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ColorAttributePointerVBOOpenGLProcessor) {
            return;
        }
        self::$jci_ColorAttributePointerVBOOpenGLProcessor = true;
        self::$instance = (new \org\allbinary\graphics\opengles\vbo\ColorAttributePointerVBOOpenGLProcessor())->jinit_ColorAttributePointerVBOOpenGLProcessor_0();
    }

    public function initFields_ColorAttributePointerVBOOpenGLProcessor(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_ColorAttributePointerVBOOpenGLProcessor_0(): this {
        $this->jinit_ObjectThreedOpenGLProcessor_0();
        $this->initFields_ColorAttributePointerVBOOpenGLProcessor();
        return $this;
    }
    public function process_2(dynamic $gl, dynamic $anyType): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_ColorAttributePointerVBOOpenGLProcessor(): void {
    \org\allbinary\graphics\opengles\vbo\ColorAttributePointerVBOOpenGLProcessor::jclinit();
}

