// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles;

class VertexAttributePointerOpenGLProcessor extends \org\allbinary\graphics\threed\min3d\renderer\processor\ObjectThreedOpenGLProcessor {
    public static bool $jci_VertexAttributePointerOpenGLProcessor = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_VertexAttributePointerOpenGLProcessor) {
            return;
        }
        self::$jci_VertexAttributePointerOpenGLProcessor = true;
        self::$instance = (new \org\allbinary\graphics\opengles\VertexAttributePointerOpenGLProcessor())->jinit_VertexAttributePointerOpenGLProcessor_0();
    }

    public function initFields_VertexAttributePointerOpenGLProcessor(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_VertexAttributePointerOpenGLProcessor_0(): this {
        $this->jinit_ObjectThreedOpenGLProcessor_0();
        $this->initFields_VertexAttributePointerOpenGLProcessor();
        return $this;
    }
    public function process_2(dynamic $gl, dynamic $anyType): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_VertexAttributePointerOpenGLProcessor(): void {
    \org\allbinary\graphics\opengles\VertexAttributePointerOpenGLProcessor::jclinit();
}

