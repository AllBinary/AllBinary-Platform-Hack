// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles\shader;

class UniformCameraPositionOpenGLProcessor extends \org\allbinary\graphics\opengles\shader\OpenGLObject3dProcessor {
    public static bool $jci_UniformCameraPositionOpenGLProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_UniformCameraPositionOpenGLProcessor) {
            return;
        }
        self::$jci_UniformCameraPositionOpenGLProcessor = true;
    }

    public function initFields_UniformCameraPositionOpenGLProcessor(): this {
        return $this;
    }
    public function jinit_UniformCameraPositionOpenGLProcessor_2(dynamic $shaderComposite, int $handleIndex): this {
        $this->jinit_OpenGLObject3dProcessor_0();
        $this->initFields_UniformCameraPositionOpenGLProcessor();
        return $this;
    }
    public function process_2(dynamic $gl, dynamic $anyType): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_UniformCameraPositionOpenGLProcessor(): void {
    \org\allbinary\graphics\opengles\shader\UniformCameraPositionOpenGLProcessor::jclinit();
}

