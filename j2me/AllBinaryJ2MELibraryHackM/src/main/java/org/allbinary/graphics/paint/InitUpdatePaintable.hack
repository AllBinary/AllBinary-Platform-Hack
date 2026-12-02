// Generated Code Do Not Modify
namespace org\allbinary\graphics\paint;

class InitUpdatePaintable extends \org\allbinary\graphics\paint\Paintable implements \org\allbinary\graphics\paint\InitUpdatePaintableInterface {
    public static bool $jci_InitUpdatePaintable = false;

    public static function jclinit(): void {
        if (self::$jci_InitUpdatePaintable) {
            return;
        }
        self::$jci_InitUpdatePaintable = true;
    }

    public function initFields_InitUpdatePaintable(): this {
        return $this;
    }
    public function jinit_InitUpdatePaintable_0(): this {
        $this->jinit_Paintable_0();
        $this->initFields_InitUpdatePaintable();
        return $this;
    }
    public function init_0(): void {
    }
    public function update_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_InitUpdatePaintable(): void {
    \org\allbinary\graphics\paint\InitUpdatePaintable::jclinit();
}

