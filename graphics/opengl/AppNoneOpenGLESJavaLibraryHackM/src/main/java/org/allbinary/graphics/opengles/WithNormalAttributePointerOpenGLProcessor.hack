// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles;

class WithNormalAttributePointerOpenGLProcessor extends \org\allbinary\graphics\threed\min3d\renderer\processor\ObjectThreedOpenGLProcessor {
    public static bool $jci_WithNormalAttributePointerOpenGLProcessor = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_WithNormalAttributePointerOpenGLProcessor) {
            return;
        }
        self::$jci_WithNormalAttributePointerOpenGLProcessor = true;
        self::$instance = (new \org\allbinary\graphics\opengles\WithNormalAttributePointerOpenGLProcessor())->jinit_WithNormalAttributePointerOpenGLProcessor_0();
    }

    public function initFields_WithNormalAttributePointerOpenGLProcessor(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_WithNormalAttributePointerOpenGLProcessor_0(): this {
        $this->jinit_ObjectThreedOpenGLProcessor_0();
        $this->initFields_WithNormalAttributePointerOpenGLProcessor();
        return $this;
    }
    public function process_2(dynamic $gl, dynamic $aObject3d): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_WithNormalAttributePointerOpenGLProcessor(): void {
    \org\allbinary\graphics\opengles\WithNormalAttributePointerOpenGLProcessor::jclinit();
}

