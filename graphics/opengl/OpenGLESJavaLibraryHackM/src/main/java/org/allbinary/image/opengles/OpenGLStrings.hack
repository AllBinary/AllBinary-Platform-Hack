// Generated Code Do Not Modify
namespace org\allbinary\image\opengles;

class OpenGLStrings extends \java\lang\Object_ {
    public dynamic $GL_ERROR_LABEL = null;
    public dynamic $SET = null;
    public static bool $jci_OpenGLStrings = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_OpenGLStrings) {
            return;
        }
        self::$jci_OpenGLStrings = true;
        self::$instance = (new \org\allbinary\image\opengles\OpenGLStrings())->jinit_OpenGLStrings_0();
    }

    public function initFields_OpenGLStrings(): this {
        $this->GL_ERROR_LABEL = 'GLError: ';
        $this->SET = 'set(GL10)';
        return $this;
    }

    public function jinit_OpenGLStrings_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OpenGLStrings();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLStrings(): void {
    \org\allbinary\image\opengles\OpenGLStrings::jclinit();
}

