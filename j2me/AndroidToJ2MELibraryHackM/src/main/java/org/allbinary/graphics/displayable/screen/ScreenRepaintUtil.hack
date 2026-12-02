// Generated Code Do Not Modify
namespace org\allbinary\graphics\displayable\screen;

class ScreenRepaintUtil extends \java\lang\Object_ {
    public static bool $jci_ScreenRepaintUtil = false;

    public static function jclinit(): void {
        if (self::$jci_ScreenRepaintUtil) {
            return;
        }
        self::$jci_ScreenRepaintUtil = true;
    }

    public function initFields_ScreenRepaintUtil(): this {
        return $this;
    }

    public function jinit_ScreenRepaintUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ScreenRepaintUtil();
        return $this;
    }
    public static function repaint_1(dynamic $displayable): void {
        $canvas = $displayable;
        $canvas->repaint_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_ScreenRepaintUtil(): void {
    \org\allbinary\graphics\displayable\screen\ScreenRepaintUtil::jclinit();
}

