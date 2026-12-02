// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles;

class OrthogonalLightingOpenGLProcessorFactory extends \java\lang\Object_ {
    public dynamic $sceneLightingOrthogonalModeOpenGLProcessor = null;
    public dynamic $sceneLightsOrthogonalModeOpenGLProcessor = null;
    public static bool $jci_OrthogonalLightingOpenGLProcessorFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_OrthogonalLightingOpenGLProcessorFactory) {
            return;
        }
        self::$jci_OrthogonalLightingOpenGLProcessorFactory = true;
        self::$instance = (new \org\allbinary\graphics\opengles\OrthogonalLightingOpenGLProcessorFactory())->jinit_OrthogonalLightingOpenGLProcessorFactory_0();
    }

    public function initFields_OrthogonalLightingOpenGLProcessorFactory(): this {
        $this->sceneLightingOrthogonalModeOpenGLProcessor = \org\allbinary\graphics\opengles\NullOpenGLProcessorFactory::getInstance_0();
        $this->sceneLightsOrthogonalModeOpenGLProcessor = \org\allbinary\graphics\opengles\NullOpenGLProcessorFactory::getInstance_0();
        return $this;
    }

    public function jinit_OrthogonalLightingOpenGLProcessorFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OrthogonalLightingOpenGLProcessorFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_OrthogonalLightingOpenGLProcessorFactory(): void {
    \org\allbinary\graphics\opengles\OrthogonalLightingOpenGLProcessorFactory::jclinit();
}

