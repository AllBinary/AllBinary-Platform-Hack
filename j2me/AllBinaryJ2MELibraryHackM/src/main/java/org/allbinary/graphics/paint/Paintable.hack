// Generated Code Do Not Modify
namespace org\allbinary\graphics\paint;

class Paintable extends \java\lang\Object_ implements \org\allbinary\graphics\paint\PaintableInterface {
    public static bool $jci_Paintable = false;

    public static function jclinit(): void {
        if (self::$jci_Paintable) {
            return;
        }
        self::$jci_Paintable = true;
    }

    public function initFields_Paintable(): this {
        return $this;
    }

    public function jinit_Paintable_0(): this {
        $this->jinit_Object_0();
        $this->initFields_Paintable();
        return $this;
    }
    public function setBasicColorP_1(dynamic $basicColor): void {
    }
    public function paint_1(dynamic $graphics): void {
    }
    public function paintThreed_1(dynamic $graphics): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_Paintable(): void {
    \org\allbinary\graphics\paint\Paintable::jclinit();
}

