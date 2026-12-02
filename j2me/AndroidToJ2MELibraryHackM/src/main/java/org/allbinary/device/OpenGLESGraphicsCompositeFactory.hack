// Generated Code Do Not Modify
namespace org\allbinary\device;

class OpenGLESGraphicsCompositeFactory extends \java\lang\Object_ {
    public dynamic $openGLESGraphicsFactory = null;
    public static bool $jci_OpenGLESGraphicsCompositeFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_OpenGLESGraphicsCompositeFactory) {
            return;
        }
        self::$jci_OpenGLESGraphicsCompositeFactory = true;
        self::$instance = (new \org\allbinary\device\OpenGLESGraphicsCompositeFactory())->jinit_OpenGLESGraphicsCompositeFactory_0();
    }

    public function initFields_OpenGLESGraphicsCompositeFactory(): this {
        $this->openGLESGraphicsFactory = (new \org\allbinary\device\OpenGLESGraphicsFactory())->jinit_OpenGLESGraphicsFactory_0();
        return $this;
    }

    public function jinit_OpenGLESGraphicsCompositeFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OpenGLESGraphicsCompositeFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function set_1(dynamic $openGLESGraphicsFactory): void {
        $this->openGLESGraphicsFactory = $openGLESGraphicsFactory;
    }
    public function get_0(): dynamic {
        return $this->openGLESGraphicsFactory;
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLESGraphicsCompositeFactory(): void {
    \org\allbinary\device\OpenGLESGraphicsCompositeFactory::jclinit();
}

