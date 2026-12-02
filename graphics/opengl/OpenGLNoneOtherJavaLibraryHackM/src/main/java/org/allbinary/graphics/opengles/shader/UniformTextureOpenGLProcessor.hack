// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles\shader;

class UniformTextureOpenGLProcessor extends \org\allbinary\graphics\opengles\shader\OpenGLObject3dProcessor {
    public static bool $jci_UniformTextureOpenGLProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_UniformTextureOpenGLProcessor) {
            return;
        }
        self::$jci_UniformTextureOpenGLProcessor = true;
    }

    public function initFields_UniformTextureOpenGLProcessor(): this {
        return $this;
    }
    public function jinit_UniformTextureOpenGLProcessor_2(dynamic $shaderComposite, int $handleIndex): this {
        $this->jinit_OpenGLObject3dProcessor_0();
        $this->initFields_UniformTextureOpenGLProcessor();
        return $this;
    }
    public function process_3(dynamic $gl, dynamic $unused, int $index): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_UniformTextureOpenGLProcessor(): void {
    \org\allbinary\graphics\opengles\shader\UniformTextureOpenGLProcessor::jclinit();
}

