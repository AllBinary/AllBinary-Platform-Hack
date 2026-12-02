// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles\shader;

class AppRendererShaderUpdaterFactory extends \org\allbinary\graphics\opengles\shader\ShaderUpdater {
    public dynamic $NULL_SHADER_COMPOSITE_ARRAY = null;
    public dynamic $shaderCompositeArray = null;
    public dynamic $shaderOpenGLProcessorArray = null;
    public static bool $jci_AppRendererShaderUpdaterFactory = false;
    public static dynamic $instanceC = null;

    public static function jclinit(): void {
        if (self::$jci_AppRendererShaderUpdaterFactory) {
            return;
        }
        self::$jci_AppRendererShaderUpdaterFactory = true;
        self::$instanceC = (new \org\allbinary\graphics\opengles\shader\AppRendererShaderUpdaterFactory())->jinit_AppRendererShaderUpdaterFactory_0();
    }

    public function initFields_AppRendererShaderUpdaterFactory(): this {
        $this->NULL_SHADER_COMPOSITE_ARRAY = \JR::newArray(0, null);
        $this->shaderCompositeArray = $this->NULL_SHADER_COMPOSITE_ARRAY;
        $this->shaderOpenGLProcessorArray = \JR::newArray(0, null);
        return $this;
    }

    public function jinit_AppRendererShaderUpdaterFactory_0(): this {
        $this->jinit_ShaderUpdater_0();
        $this->initFields_AppRendererShaderUpdaterFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instanceC;
    }
    public function getTestShaders_0(): dynamic {
        return $this->shaderOpenGLProcessorArray;
    }
    public function setShaderComposite_1(dynamic $object3d): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_AppRendererShaderUpdaterFactory(): void {
    \org\allbinary\graphics\opengles\shader\AppRendererShaderUpdaterFactory::jclinit();
}

