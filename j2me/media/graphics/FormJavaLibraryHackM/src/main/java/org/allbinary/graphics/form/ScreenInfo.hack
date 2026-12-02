// Generated Code Do Not Modify
namespace org\allbinary\graphics\form;

class ScreenInfo extends \java\lang\Object_ {
    public int $SMALL_WIDTH = 0;
    public int $SMALL_HEIGHT = 0;
    public int $MEDIUM_WIDTH = 0;
    public int $MEDIUM_HEIGHT = 0;
    public static bool $jci_ScreenInfo = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ScreenInfo) {
            return;
        }
        self::$jci_ScreenInfo = true;
        self::$instance = (new \org\allbinary\graphics\form\ScreenInfo())->jinit_ScreenInfo_0();
    }

    public function initFields_ScreenInfo(): this {
        $this->SMALL_WIDTH = 320;
        $this->SMALL_HEIGHT = 240;
        $this->MEDIUM_WIDTH = 800;
        $this->MEDIUM_HEIGHT = 600;
        return $this;
    }

    public function jinit_ScreenInfo_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ScreenInfo();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_ScreenInfo(): void {
    \org\allbinary\graphics\form\ScreenInfo::jclinit();
}

