// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles\shader;

class PlatformShaderComposite extends \org\allbinary\graphics\opengles\shader\ShaderComposite {
    public static bool $jci_PlatformShaderComposite = false;

    public static function jclinit(): void {
        if (self::$jci_PlatformShaderComposite) {
            return;
        }
        self::$jci_PlatformShaderComposite = true;
    }

    public function initFields_PlatformShaderComposite(): this {
        return $this;
    }
    public function jinit_PlatformShaderComposite_7(dynamic $requiresOpenGLVersion, dynamic $shaderArray, dynamic $compositeShaderUpdater, dynamic $shaderInitializer, dynamic $modelViewProjection, dynamic $colorOpenGLProcessor, dynamic $vertexOpenGLProcessor): this {
        $this->jinit_ShaderComposite_8($requiresOpenGLVersion, $shaderArray, $compositeShaderUpdater, $shaderInitializer, $modelViewProjection, $colorOpenGLProcessor, $vertexOpenGLProcessor, \org\allbinary\graphics\opengles\NullOpenGLProcessorFactory::getInstance_0());
        $this->initFields_PlatformShaderComposite();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_PlatformShaderComposite(): void {
    \org\allbinary\graphics\opengles\shader\PlatformShaderComposite::jclinit();
}

