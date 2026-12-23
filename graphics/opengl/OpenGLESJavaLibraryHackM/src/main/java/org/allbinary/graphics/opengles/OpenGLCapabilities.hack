// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles;

class OpenGLCapabilities extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public bool $CUSTOM_GL_SURFACE_VIEW = false;
    public dynamic $stringUtil = null;
    public bool $initialized = false;
    public dynamic $glVersionString = null;
    public dynamic $glShaderVersionString = null;
    public int $shaderVersion = 0;
    public dynamic $glRenderer = null;
    public dynamic $glVendor = null;
    public dynamic $glExtensions = null;
    public bool $possiblyAccelerated = false;
    public dynamic $acceleratedString = null;
    public int $maxTextureSize = 0;
    public dynamic $VERSION_1_0 = null;
    public dynamic $VERSION_1_1 = null;
    public dynamic $VERSION_2_0 = null;
    public dynamic $VERSION_3_0 = null;
    public dynamic $VERSION_3_1 = null;
    public dynamic $VERSION_3_2 = null;
    public dynamic $VERSION_HIGHER_THAN_EXISTS = null;
    public dynamic $VERSION_UNK = null;
    public dynamic $GL_EXT_GPU_SHADER_100 = null;
    public dynamic $GL_EXT_GPU_SHADER4 = null;
    public dynamic $glVersion = null;
    public dynamic $glInstanceVersion = null;
    public bool $glExtensionDrawTexture = false;
    public bool $glThreedDrawTexture = false;
    public bool $glExtensionGPUShader4 = false;
    public bool $glExtensionGPUShader100 = false;
    public bool $vertexBufferObjectSupport = false;
    public static bool $jci_OpenGLCapabilities = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_OpenGLCapabilities) {
            return;
        }
        self::$jci_OpenGLCapabilities = true;
        self::$instance = (new \org\allbinary\graphics\opengles\OpenGLCapabilities())->jinit_OpenGLCapabilities_0();
    }

    public function initFields_OpenGLCapabilities(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->CUSTOM_GL_SURFACE_VIEW = true;
        $this->stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        $this->initialized = false;
        $this->glVersionString = $this->stringUtil->EMPTY_STRING;
        $this->glShaderVersionString = $this->stringUtil->EMPTY_STRING;
        $this->shaderVersion = 0;
        $this->glRenderer = $this->stringUtil->EMPTY_STRING;
        $this->glVendor = $this->stringUtil->EMPTY_STRING;
        $this->glExtensions = $this->stringUtil->EMPTY_STRING;
        $this->acceleratedString = $this->stringUtil->EMPTY_STRING;
        $this->maxTextureSize = 64;
        $this->VERSION_1_0 = '1.0';
        $this->VERSION_1_1 = '1.1';
        $this->VERSION_2_0 = '2.0';
        $this->VERSION_3_0 = '3.0';
        $this->VERSION_3_1 = '3.1';
        $this->VERSION_3_2 = '3.2';
        $this->VERSION_HIGHER_THAN_EXISTS = '999.999';
        $this->VERSION_UNK = 'Unk';
        $this->GL_EXT_GPU_SHADER_100 = 'GL_ARB_shading_language_100';
        $this->GL_EXT_GPU_SHADER4 = 'GL_EXT_gpu_shader4';
        $this->glVersion = $this->glVersionString;
        $this->glInstanceVersion = $this->VERSION_UNK;
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_OpenGLCapabilities_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OpenGLCapabilities();
        return $this;
    }
    public function isInitialized_0(): bool {
        return $this->initialized;
    }
    public function requireInitialization_0(): void {
    }
    public function initCapabilities_1(dynamic $gl): void {
        $METHOD_NAME = 'initGLCapabilities';
        try {
            $features = \org\allbinary\game\configuration\feature\Features::getInstance_0();
            $openGLFeatureFactory = \org\allbinary\graphics\opengles\OpenGLFeatureFactory::getInstance_0();
            $openGLImageSpecificFactory = \org\allbinary\image\opengles\OpenGLImageSpecificFactory::getInstance_0();
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $this->glVersionString = $gl->glGetString_1(\javax\microedition\khronos\opengles\GL10_jstatics::$GL_VERSION);
            $GL_SHADING_LANGUAGE_VERSION = 0x8b8c;
            $fixedES = (($this->glVersionString !== null) && (((\JS::startsWith_1($this->glVersionString, 'OpenGL ES-CM 1.') || \JS::startsWith_1($this->glVersionString, 'OpenGL ES-CL 1.')) || \JS::startsWith_1($this->glVersionString, 'OpenGL ES 1.'))));
            $this->glShaderVersionString = ($fixedES ? \JR::nul() : $gl->glGetString_1($GL_SHADING_LANGUAGE_VERSION));
            if (($this->glShaderVersionString === null)) {
                $this->glShaderVersionString = $this->stringUtil->EMPTY_STRING;
            }
            try {
                if ((($this->glShaderVersionString !== null) && (\JS::indexOf_1($this->glShaderVersionString, 46) >= 0))) {
                    $startIndex = \JS::lastIndexOf_1($this->glShaderVersionString, 32);
                    if (($startIndex >= 0)) {
                        $this->glShaderVersionString = \JS::substring_1($this->glShaderVersionString, \JR::i32($startIndex + 1));
                    }
                    $this->shaderVersion = \java\lang\Integer::parseInt_1(\JS::replace_2($this->glShaderVersionString, \org\allbinary\string\CommonSeps::getInstance_0()->PERIOD, \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING));
                }
            } catch (\Throwable $jxN73086) {
                $jcN73086 = \JR::caught($jxN73086);
                if (($jcN73086 is \java\lang\Exception)) {
                    $e = $jcN73086;
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $METHOD_NAME, $e);
                } else {
                    throw $jxN73086;
                }
            }
            $this->glRenderer = $gl->glGetString_1(\javax\microedition\khronos\opengles\GL10_jstatics::$GL_RENDERER);
            $this->glVendor = $gl->glGetString_1(\javax\microedition\khronos\opengles\GL10_jstatics::$GL_VENDOR);
            $this->glExtensions = $gl->glGetString_1(\javax\microedition\khronos\opengles\GL10_jstatics::$GL_EXTENSIONS);
            if ((\JS::indexOf_1($this->glExtensions, $this->GL_EXT_GPU_SHADER_100) >= 0)) {
                $this->glExtensionGPUShader100 = true;
            } else {
                $this->glExtensionGPUShader100 = false;
            }
            if ((\JS::indexOf_1($this->glExtensions, $this->GL_EXT_GPU_SHADER4) >= 0)) {
                $this->glExtensionGPUShader4 = true;
            } else {
                $this->glExtensionGPUShader4 = false;
            }
            if (($this->glRenderer === null)) {
                $this->glRenderer = $this->stringUtil->EMPTY_STRING;
            }
            if ((\JS::indexOf_1(\JS::toLowerCase_0($this->glRenderer), 'pixelflinger') >= 0)) {
                $this->acceleratedString = ('Probably Not for ' . \JR::s($this->glRenderer));
                $this->possiblyAccelerated = false;
            } else {
                $this->acceleratedString = ('Probably for ' . \JR::s($this->glRenderer));
                $this->possiblyAccelerated = true;
            }
            $this->glExtensionDrawTexture = false;
            if (($this->glVersionString === null)) {
                $this->glVersionString = $this->stringUtil->EMPTY_STRING;
                $this->glVersion = $this->VERSION_UNK;
            } else if ((\JS::indexOf_1($this->glVersionString, ' 1.0') >= 0)) {
                $this->glVersion = $this->VERSION_1_0;
            } else if ((\JS::indexOf_1($this->glVersionString, ' 1.1') >= 0)) {
                $this->glVersion = $this->VERSION_1_1;
            } else if (\JS::startsWith_1($this->glVersionString, 'OpenGL ES 2.0')) {
                $this->glVersion = $this->VERSION_2_0;
            } else if (\JS::startsWith_1($this->glVersionString, 'OpenGL ES 3.0')) {
                $this->glVersion = $this->VERSION_3_0;
            } else if (\JS::startsWith_1($this->glVersionString, 'OpenGL ES 3.1')) {
                $this->glVersion = $this->VERSION_3_1;
            } else if (\JS::startsWith_1($this->glVersionString, 'OpenGL ES 3.2')) {
                $this->glVersion = $this->VERSION_3_2;
            } else {
                $this->glVersion = $this->VERSION_UNK;
            }
            if (($gl is \javax\microedition\khronos\opengles\GL11)) {
                $this->glInstanceVersion = $this->VERSION_1_1;
            } else if (($gl is \javax\microedition\khronos\opengles\GL10)) {
                $this->glInstanceVersion = $this->VERSION_1_0;
            }
            if (($this->glVendor === null)) {
                $this->glVendor = $this->stringUtil->EMPTY_STRING;
            }
            if (($this->glExtensions === null)) {
                $this->glExtensions = $this->stringUtil->EMPTY_STRING;
            }
            if ($this->possiblyAccelerated) {
                \org\allbinary\logic\communication\log\PreLogUtil::put_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('VBO:?')->appendboolean_1((($this->glInstanceVersion === $this->VERSION_1_1)))->append_1('||')->appendboolean_1($this->isExtension_1($openGLFeatureFactory->OPENGL_VERTEX_BUFFER_OBJECT))->toString_0(), $this, $METHOD_NAME);
                if (((($this->glInstanceVersion === $this->VERSION_1_1) || $this->isExtension_1($openGLFeatureFactory->OPENGL_VERTEX_BUFFER_OBJECT)))) {
                    if (\org\allbinary\AndroidUtil::isAndroid_0()) {
                        \org\allbinary\logic\communication\log\PreLogUtil::put_3('VBO implementation was detected, but disabled by default for Android', $this, $METHOD_NAME);
                    } else {
                        \org\allbinary\logic\communication\log\PreLogUtil::put_3('VBO implementation was detected, but disabled for now', $this, $METHOD_NAME);
                    }
                }
            }
            $stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
            if ($features->isDefault_1($openGLFeatureFactory->OPENGL_AUTO_SELECT)) {
                if ($this->vertexBufferObjectSupport) {
                    $openGLImageSpecificFactory->setImageFactory_1((new \org\allbinary\image\opengles\OpenGLESGL11VBOImageFactory())->jinit_OpenGLESGL11VBOImageFactory_0());
                } else {
                    $stringBuffer->append_1('OpenGL is on but ');
                    $stringBuffer->append_1($stringUtil->toString_1($openGLFeatureFactory->OPENGL_DRAW_TEXTURE));
                    $stringBuffer->append_1(' was not available');
                    \org\allbinary\logic\communication\log\PreLogUtil::put_3($stringBuffer->toString_0(), $this, $METHOD_NAME);
                    $openGLImageSpecificFactory->setImageFactory_1((new \org\allbinary\image\opengles\OpenGLESGL10ImageFactory())->jinit_OpenGLESGL10ImageFactory_0());
                }
            } else {
                $stringBuffer->append_1($stringUtil->toString_1($openGLFeatureFactory->OPENGL_AUTO_SELECT));
                $stringBuffer->append_1(' is not on');
                \org\allbinary\logic\communication\log\PreLogUtil::put_3($stringBuffer->toString_0(), $this, $METHOD_NAME);
                $openGLImageSpecificFactory->setImageFactory_1((new \org\allbinary\image\opengles\OpenGLESGL10ImageFactory())->jinit_OpenGLESGL10ImageFactory_0());
            }
            $maxTextureSizeArray = \JR::newArray(1, 0, 'INT');
            $gl->glGetIntegerv_3(\javax\microedition\khronos\opengles\GL10_jstatics::$GL_MAX_TEXTURE_SIZE, $maxTextureSizeArray, 0);
            $this->maxTextureSize = $maxTextureSizeArray->a[0];
            $this->initialized = true;
        } catch (\Throwable $jxN72508) {
            $jcN72508 = \JR::caught($jxN72508);
            if (($jcN72508 is \java\lang\Exception)) {
                $e = $jcN72508;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $METHOD_NAME, $e);
            } else {
                throw $jxN72508;
            }
        }
    }
    public function isExtension_1(dynamic $gameFeature): bool {
        $index = \JS::indexOf_1($this->glExtensions, $gameFeature->getName_0());
        if (($index >= 0)) {
            return true;
        } else {
            return false;
        }
    }
    public function isGlExtensionDrawTexture_0(): bool {
        $this->requireInitialization_0();
        return $this->glExtensionDrawTexture;
    }
    public function isGlExtensionGPUShader100_0(): bool {
        return $this->glExtensionGPUShader100;
    }
    public function isGlExtensionGPUShader4_0(): bool {
        $this->requireInitialization_0();
        return $this->glExtensionGPUShader4;
    }
    public function getGlVersion_0(): dynamic {
        $this->requireInitialization_0();
        return $this->glVersion;
    }
    public function getGlVersionString_0(): dynamic {
        $this->requireInitialization_0();
        return $this->glVersionString;
    }
    public function getGlShaderVersion_0(): dynamic {
        $this->requireInitialization_0();
        return $this->glShaderVersionString;
    }
    public function isGlThreedDrawTexture_0(): bool {
        $this->requireInitialization_0();
        return $this->glThreedDrawTexture;
    }
    public function getGlRenderer_0(): dynamic {
        $this->requireInitialization_0();
        return $this->glRenderer;
    }
    public function isVertexBufferObjectSupport_0(): bool {
        $this->requireInitialization_0();
        return $this->vertexBufferObjectSupport;
    }
    public function isTextureSizeValid_1(int $widthAndHeight): bool {
        $this->requireInitialization_0();
        if (($this->maxTextureSize >= $widthAndHeight)) {
            return true;
        }
        return false;
    }
    public function toString_0(): dynamic {
        $commonSeps = \org\allbinary\string\CommonSeps::getInstance_0();
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1('GL_VERSION: ');
        $stringBuffer->append_1($this->glVersionString);
        $stringBuffer->append_1(' GL_SHADING_LANGUAGE_VERSION: ');
        $stringBuffer->append_1($this->glShaderVersionString);
        $stringBuffer->append_1(' GL_RENDERER: ');
        $stringBuffer->append_1($this->glRenderer);
        $stringBuffer->append_1(' GL_VENDOR: ');
        $stringBuffer->append_1($this->glVendor);
        $stringBuffer->append_1($commonSeps->NEW_LINE);
        $stringBuffer->append_1(' Is Accelerated: ');
        $stringBuffer->append_1($this->acceleratedString);
        $stringBuffer->append_1($commonSeps->NEW_LINE);
        $stringBuffer->append_1(' VBO Support: ');
        $stringBuffer->appendboolean_1($this->isVertexBufferObjectSupport_0());
        $stringBuffer->append_1($commonSeps->NEW_LINE);
        $stringBuffer->append_1(' Max Texture Size: ');
        $stringBuffer->appendint_1($this->maxTextureSize);
        $stringBuffer->append_1($commonSeps->NEW_LINE);
        $stringBuffer->append_1(' GL_EXTENSIONS: ');
        try {
            $tokenizer = (new \org\allbinary\logic\string\tokens\Tokenizer())->jinit_Tokenizer_1($commonSeps->SPACE);
            $list = $tokenizer->getTokensFromString_2($this->glExtensions, (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0());
            $size = $list->size_0();
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $stringBuffer->append_1($commonSeps->NEW_LINE);
                $stringBuffer->append_1($this->stringUtil->toString_1($list->objectArray->a[$index]));
            }
        } catch (\Throwable $jxN77834) {
            $jcN77834 = \JR::caught($jxN77834);
            if (($jcN77834 is \java\lang\Exception)) {
                $e = $jcN77834;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($commonStrings->EXCEPTION, $this, $commonStrings->TOSTRING, $e);
            } else {
                throw $jxN77834;
            }
        }
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLCapabilities(): void {
    \org\allbinary\graphics\opengles\OpenGLCapabilities::jclinit();
}

