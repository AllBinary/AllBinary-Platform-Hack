// Generated Code Do Not Modify
namespace javax\microedition\khronos\egl;

class EGLConfig extends \java\lang\Object_ {
    public static bool $jci_EGLConfig = false;

    public static function jclinit(): void {
        if (self::$jci_EGLConfig) {
            return;
        }
        self::$jci_EGLConfig = true;
    }

    public function initFields_EGLConfig(): this {
        return $this;
    }
    public function jinit_EGLConfig_0(): this {
        $this->jinit_Object_0();
        $this->initFields_EGLConfig();
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_EGLConfig(): void {
    \javax\microedition\khronos\egl\EGLConfig::jclinit();
}

