// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles\shader;

class UniformLightPositionOpenGLProcessor extends \org\allbinary\graphics\opengles\shader\OpenGLObject3dProcessor {
    public static bool $jci_UniformLightPositionOpenGLProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_UniformLightPositionOpenGLProcessor) {
            return;
        }
        self::$jci_UniformLightPositionOpenGLProcessor = true;
    }

    public function initFields_UniformLightPositionOpenGLProcessor(): this {
        return $this;
    }
    public function jinit_UniformLightPositionOpenGLProcessor_2(dynamic $shaderComposite, int $handleIndex): this {
        $this->jinit_OpenGLObject3dProcessor_0();
        $this->initFields_UniformLightPositionOpenGLProcessor();
        return $this;
    }
    public function process_2(dynamic $gl, dynamic $unused): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_UniformLightPositionOpenGLProcessor(): void {
    \org\allbinary\graphics\opengles\shader\UniformLightPositionOpenGLProcessor::jclinit();
}

