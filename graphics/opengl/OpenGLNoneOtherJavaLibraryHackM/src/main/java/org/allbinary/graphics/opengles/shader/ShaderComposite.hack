// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles\shader;

class ShaderComposite extends \java\lang\Object_ {
    public dynamic $disableProgramShaderOpenGLProcessor = null;
    public dynamic $requiresOpenGLVersion = null;
    public dynamic $shaderArray = null;
    public dynamic $shaderInitializer = null;
    public dynamic $compositeShaderUpdater = null;
    public dynamic $modelViewProjection = null;
    public dynamic $colorOpenGLProcessor = null;
    public dynamic $vertexOpenGLProcessor = null;
    public dynamic $useProgramShaderOpenGLProcessor = null;
    public dynamic $shaderMatrixOpenGLProcessor = null;
    public dynamic $colorEnableVertexAttribArrayOpenGLProcessor = null;
    public dynamic $normalEnableVertexAttribArrayOpenGLProcessor = null;
    public dynamic $vertexEnableVertexAttribArrayOpenGLProcessor = null;
    public dynamic $textureEnableVertexAttribArrayOpenGLProcessor = null;
    public dynamic $colorDisableVertexAttribArrayOpenGLProcessor = null;
    public dynamic $normalDisableVertexAttribArrayOpenGLProcessor = null;
    public dynamic $vertexDisableVertexAttribArrayOpenGLProcessor = null;
    public dynamic $textureDisableVertexAttribArrayOpenGLProcessor = null;
    public dynamic $uniformLightPositionOpenGLProcessor = null;
    public dynamic $uniformLightColorOpenGLProcessor = null;
    public dynamic $uniformCameraPositionOpenGLProcessor = null;
    public dynamic $uniformTextureUnitOpenGLProcessor = null;
    public int $programHandle = 0;
    public static bool $jci_ShaderComposite = false;

    public static function jclinit(): void {
        if (self::$jci_ShaderComposite) {
            return;
        }
        self::$jci_ShaderComposite = true;
    }

    public function initFields_ShaderComposite(): this {
        $this->useProgramShaderOpenGLProcessor = \org\allbinary\graphics\opengles\NullOpenGLProcessorFactory::getInstance_0();
        $this->shaderMatrixOpenGLProcessor = \org\allbinary\graphics\opengles\NullOpenGLProcessorFactory::getInstance_0();
        $this->colorEnableVertexAttribArrayOpenGLProcessor = \org\allbinary\graphics\opengles\NullOpenGLProcessorFactory::getInstance_0();
        $this->normalEnableVertexAttribArrayOpenGLProcessor = \org\allbinary\graphics\opengles\NullOpenGLProcessorFactory::getInstance_0();
        $this->vertexEnableVertexAttribArrayOpenGLProcessor = \org\allbinary\graphics\opengles\NullOpenGLProcessorFactory::getInstance_0();
        $this->textureEnableVertexAttribArrayOpenGLProcessor = \org\allbinary\graphics\opengles\NullOpenGLProcessorFactory::getInstance_0();
        $this->colorDisableVertexAttribArrayOpenGLProcessor = \org\allbinary\graphics\opengles\NullOpenGLProcessorFactory::getInstance_0();
        $this->normalDisableVertexAttribArrayOpenGLProcessor = \org\allbinary\graphics\opengles\NullOpenGLProcessorFactory::getInstance_0();
        $this->vertexDisableVertexAttribArrayOpenGLProcessor = \org\allbinary\graphics\opengles\NullOpenGLProcessorFactory::getInstance_0();
        $this->textureDisableVertexAttribArrayOpenGLProcessor = \org\allbinary\graphics\opengles\NullOpenGLProcessorFactory::getInstance_0();
        $this->uniformLightPositionOpenGLProcessor = \org\allbinary\graphics\opengles\shader\NullOpenGLTextureProcessor::getInstance_0();
        $this->uniformLightColorOpenGLProcessor = \org\allbinary\graphics\opengles\shader\NullOpenGLTextureProcessor::getInstance_0();
        $this->uniformCameraPositionOpenGLProcessor = \org\allbinary\graphics\opengles\shader\NullOpenGLTextureProcessor::getInstance_0();
        $this->uniformTextureUnitOpenGLProcessor = \org\allbinary\graphics\opengles\shader\NullOpenGLTextureProcessor::getInstance_0();
        return $this;
    }
    public function jinit_ShaderComposite_8(dynamic $requiresOpenGLVersion, dynamic $shaderArray, dynamic $compositeShaderUpdater, dynamic $shaderInitializer, dynamic $modelViewProjection, dynamic $colorOpenGLProcessor, dynamic $vertexOpenGLProcessor, dynamic $disableProgramShaderOpenGLProcessor): this {
        $this->jinit_Object_0();
        $this->initFields_ShaderComposite();
        $this->requiresOpenGLVersion = $requiresOpenGLVersion;
        $this->shaderArray = $shaderArray;
        $this->shaderInitializer = $shaderInitializer;
        $this->compositeShaderUpdater = $compositeShaderUpdater;
        $this->modelViewProjection = $modelViewProjection;
        $this->colorOpenGLProcessor = $colorOpenGLProcessor;
        $this->vertexOpenGLProcessor = $vertexOpenGLProcessor;
        $this->disableProgramShaderOpenGLProcessor = $disableProgramShaderOpenGLProcessor;
        return $this;
    }
    public function init_1(dynamic $gl): void {
        $this->programHandle = $this->shaderInitializer->init_3($gl, $this->shaderArray, \org\allbinary\logic\string\StringUtil::getInstance_0()->getArrayInstance_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_ShaderComposite(): void {
    \org\allbinary\graphics\opengles\shader\ShaderComposite::jclinit();
}

