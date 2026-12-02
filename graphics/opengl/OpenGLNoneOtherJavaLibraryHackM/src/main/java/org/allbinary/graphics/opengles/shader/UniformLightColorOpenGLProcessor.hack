// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles\shader;

class UniformLightColorOpenGLProcessor extends \org\allbinary\graphics\opengles\shader\OpenGLObject3dProcessor {
    public static bool $jci_UniformLightColorOpenGLProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_UniformLightColorOpenGLProcessor) {
            return;
        }
        self::$jci_UniformLightColorOpenGLProcessor = true;
    }

    public function initFields_UniformLightColorOpenGLProcessor(): this {
        return $this;
    }
    public function jinit_UniformLightColorOpenGLProcessor_2(dynamic $shaderComposite, int $handleIndex): this {
        $this->jinit_OpenGLObject3dProcessor_0();
        $this->initFields_UniformLightColorOpenGLProcessor();
        return $this;
    }
    public function process_2(dynamic $gl, dynamic $unused): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_UniformLightColorOpenGLProcessor(): void {
    \org\allbinary\graphics\opengles\shader\UniformLightColorOpenGLProcessor::jclinit();
}

