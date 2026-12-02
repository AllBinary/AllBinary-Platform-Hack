// Generated Code Do Not Modify
namespace org\allbinary\input;

class TouchJ2ME extends \java\lang\Object_ {
    public static bool $jci_TouchJ2ME = false;

    public static function jclinit(): void {
        if (self::$jci_TouchJ2ME) {
            return;
        }
        self::$jci_TouchJ2ME = true;
    }

    public function initFields_TouchJ2ME(): this {
        return $this;
    }
    public function jinit_TouchJ2ME_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TouchJ2ME();
        return $this;
    }
    public function pointerDragged_2(int $x, int $y): void {
    }
    public function pointerPressed_2(int $x, int $y): void {
    }
    public function pointerReleased_2(int $x, int $y): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_TouchJ2ME(): void {
    \org\allbinary\input\TouchJ2ME::jclinit();
}

