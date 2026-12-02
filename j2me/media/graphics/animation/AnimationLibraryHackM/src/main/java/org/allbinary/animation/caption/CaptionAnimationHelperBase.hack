// Generated Code Do Not Modify
namespace org\allbinary\animation\caption;

class CaptionAnimationHelperBase extends \org\allbinary\animation\Animation {
    public static bool $jci_CaptionAnimationHelperBase = false;
    public static dynamic $INSTANCE = null;

    public static function jclinit(): void {
        if (self::$jci_CaptionAnimationHelperBase) {
            return;
        }
        self::$jci_CaptionAnimationHelperBase = true;
        self::$INSTANCE = (new \org\allbinary\animation\caption\CaptionAnimationHelperBase())->jinit_CaptionAnimationHelperBase_0();
    }

    public function initFields_CaptionAnimationHelperBase(): this {
        return $this;
    }

    public function jinit_CaptionAnimationHelperBase_0(): this {
        $this->jinit_Animation_0();
        $this->initFields_CaptionAnimationHelperBase();
        return $this;
    }
    public function isShowing_0(): bool {
        return false;
    }
    public function tick_0(): void {
    }
    public function update_2(dynamic $message, dynamic $basicColor): void {
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_CaptionAnimationHelperBase(): void {
    \org\allbinary\animation\caption\CaptionAnimationHelperBase::jclinit();
}

