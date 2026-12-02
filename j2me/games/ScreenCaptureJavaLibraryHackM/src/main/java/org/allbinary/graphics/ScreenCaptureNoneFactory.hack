// Generated Code Do Not Modify
namespace org\allbinary\graphics;

class ScreenCaptureNoneFactory extends \java\lang\Object_ {
    public static bool $jci_ScreenCaptureNoneFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ScreenCaptureNoneFactory) {
            return;
        }
        self::$jci_ScreenCaptureNoneFactory = true;
        self::$instance = (new \org\allbinary\graphics\ScreenCapture())->jinit_ScreenCapture_0();
    }

    public function initFields_ScreenCaptureNoneFactory(): this {
        return $this;
    }

    public function jinit_ScreenCaptureNoneFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ScreenCaptureNoneFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_ScreenCaptureNoneFactory(): void {
    \org\allbinary\graphics\ScreenCaptureNoneFactory::jclinit();
}

