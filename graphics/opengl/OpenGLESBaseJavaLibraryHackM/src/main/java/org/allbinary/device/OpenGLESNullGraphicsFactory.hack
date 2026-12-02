// Generated Code Do Not Modify
namespace org\allbinary\device;

class OpenGLESNullGraphicsFactory extends \java\lang\Object_ {
    public static bool $jci_OpenGLESNullGraphicsFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_OpenGLESNullGraphicsFactory) {
            return;
        }
        self::$jci_OpenGLESNullGraphicsFactory = true;
        self::$instance = (new \org\allbinary\device\OpenGLESGraphics())->jinit_OpenGLESGraphics_0();
    }

    public function initFields_OpenGLESNullGraphicsFactory(): this {
        return $this;
    }

    public function jinit_OpenGLESNullGraphicsFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OpenGLESNullGraphicsFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLESNullGraphicsFactory(): void {
    \org\allbinary\device\OpenGLESNullGraphicsFactory::jclinit();
}

