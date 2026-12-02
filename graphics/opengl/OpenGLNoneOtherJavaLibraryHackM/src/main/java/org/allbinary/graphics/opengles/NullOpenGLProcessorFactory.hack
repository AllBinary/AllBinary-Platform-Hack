// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles;

class NullOpenGLProcessorFactory extends \java\lang\Object_ {
    public static bool $jci_NullOpenGLProcessorFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_NullOpenGLProcessorFactory) {
            return;
        }
        self::$jci_NullOpenGLProcessorFactory = true;
        self::$instance = (new \org\allbinary\graphics\opengles\OpenGLProcessor())->jinit_OpenGLProcessor_0();
    }

    public function initFields_NullOpenGLProcessorFactory(): this {
        return $this;
    }

    public function jinit_NullOpenGLProcessorFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NullOpenGLProcessorFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_NullOpenGLProcessorFactory(): void {
    \org\allbinary\graphics\opengles\NullOpenGLProcessorFactory::jclinit();
}

