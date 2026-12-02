// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles\shader;

class ShaderOpenGLProcessor extends \org\allbinary\graphics\opengles\OpenGLProcessor {
    public static bool $jci_ShaderOpenGLProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_ShaderOpenGLProcessor) {
            return;
        }
        self::$jci_ShaderOpenGLProcessor = true;
    }

    public function initFields_ShaderOpenGLProcessor(): this {
        return $this;
    }
    public function jinit_ShaderOpenGLProcessor_0(): this {
        $this->jinit_OpenGLProcessor_0();
        $this->initFields_ShaderOpenGLProcessor();
        return $this;
    }
    public function process0_1(dynamic $gl): void {
    }
    public function process1_1(dynamic $gl): void {
    }
    public function process_1(dynamic $gl): void {
    }
    public function process2_1(dynamic $gl): void {
    }
    public function process3_1(dynamic $gl): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_ShaderOpenGLProcessor(): void {
    \org\allbinary\graphics\opengles\shader\ShaderOpenGLProcessor::jclinit();
}

