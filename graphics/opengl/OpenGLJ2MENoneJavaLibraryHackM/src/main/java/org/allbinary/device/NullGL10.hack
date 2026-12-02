// Generated Code Do Not Modify
namespace org\allbinary\device;

class NullGL10 extends \java\lang\Object_ implements \javax\microedition\khronos\opengles\GL10 {
    public static bool $jci_NullGL10 = false;
    public static dynamic $NULL_GL10 = null;

    public static function jclinit(): void {
        if (self::$jci_NullGL10) {
            return;
        }
        self::$jci_NullGL10 = true;
        self::$NULL_GL10 = (new \org\allbinary\device\NullGL10())->jinit_NullGL10_0();
    }

    public function initFields_NullGL10(): this {
        return $this;
    }

    public function jinit_NullGL10_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NullGL10();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_NullGL10(): void {
    \org\allbinary\device\NullGL10::jclinit();
}

