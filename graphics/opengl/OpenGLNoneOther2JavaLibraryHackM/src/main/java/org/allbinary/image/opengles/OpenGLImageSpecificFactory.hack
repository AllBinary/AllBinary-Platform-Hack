// Generated Code Do Not Modify
namespace org\allbinary\image\opengles;

class OpenGLImageSpecificFactory extends \java\lang\Object_ {
    public bool $updating = false;
    public static bool $jci_OpenGLImageSpecificFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_OpenGLImageSpecificFactory) {
            return;
        }
        self::$jci_OpenGLImageSpecificFactory = true;
        self::$instance = (new \org\allbinary\image\opengles\OpenGLImageSpecificFactory())->jinit_OpenGLImageSpecificFactory_0();
    }

    public function initFields_OpenGLImageSpecificFactory(): this {
        $this->updating = false;
        return $this;
    }

    public function jinit_OpenGLImageSpecificFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OpenGLImageSpecificFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLImageSpecificFactory(): void {
    \org\allbinary\image\opengles\OpenGLImageSpecificFactory::jclinit();
}

