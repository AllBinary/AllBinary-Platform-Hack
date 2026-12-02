// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles;

class EnableFacesShaderOpenGLProcessor extends \org\allbinary\graphics\threed\min3d\renderer\processor\ObjectThreedOpenGLProcessor {
    public static bool $jci_EnableFacesShaderOpenGLProcessor = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_EnableFacesShaderOpenGLProcessor) {
            return;
        }
        self::$jci_EnableFacesShaderOpenGLProcessor = true;
        self::$instance = (new \org\allbinary\graphics\opengles\EnableFacesShaderOpenGLProcessor())->jinit_EnableFacesShaderOpenGLProcessor_0();
    }

    public function initFields_EnableFacesShaderOpenGLProcessor(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_EnableFacesShaderOpenGLProcessor_0(): this {
        $this->jinit_ObjectThreedOpenGLProcessor_0();
        $this->initFields_EnableFacesShaderOpenGLProcessor();
        return $this;
    }
    public function process_2(dynamic $gl, dynamic $anyType): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_EnableFacesShaderOpenGLProcessor(): void {
    \org\allbinary\graphics\opengles\EnableFacesShaderOpenGLProcessor::jclinit();
}

