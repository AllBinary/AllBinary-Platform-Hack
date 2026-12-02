// Generated Code Do Not Modify
namespace org\allbinary\device;

class OpenGLESGraphicsFactory extends \java\lang\Object_ {
    public static bool $jci_OpenGLESGraphicsFactory = false;

    public static function jclinit(): void {
        if (self::$jci_OpenGLESGraphicsFactory) {
            return;
        }
        self::$jci_OpenGLESGraphicsFactory = true;
    }

    public function initFields_OpenGLESGraphicsFactory(): this {
        return $this;
    }

    public function jinit_OpenGLESGraphicsFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OpenGLESGraphicsFactory();
        return $this;
    }
    public function getOpenGLESGraphicsInstance_0(): dynamic {
        return \org\allbinary\device\OpenGLESNullGraphicsFactory::getInstance_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLESGraphicsFactory(): void {
    \org\allbinary\device\OpenGLESGraphicsFactory::jclinit();
}

