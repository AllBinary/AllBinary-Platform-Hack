// Generated Code Do Not Modify
namespace org\allbinary\game\paint;

class ColorFillBasePaintable extends \org\allbinary\graphics\paint\Paintable implements \org\allbinary\graphics\color\ColorCompositeInterface {
    public dynamic $basicColor = null;
    public int $colorP = 0;
    public static bool $jci_ColorFillBasePaintable = false;

    public static function jclinit(): void {
        if (self::$jci_ColorFillBasePaintable) {
            return;
        }
        self::$jci_ColorFillBasePaintable = true;
    }

    public function initFields_ColorFillBasePaintable(): this {
        $this->basicColor = \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->WHITE;
        return $this;
    }
    public function jinit_ColorFillBasePaintable_1(dynamic $basicColor): this {
        $this->jinit_Paintable_0();
        $this->initFields_ColorFillBasePaintable();
        $this->setBasicColorP_1($basicColor);
        return $this;
    }
    public function setBasicColorP_1(dynamic $basicColor): void {
        $this->basicColor = $basicColor;
        $this->setColor_1($this->getBasicColorP_0()->intValue_0());
    }
    public function getBasicColorP_0(): dynamic {
        return $this->basicColor;
    }
    public function getColor_0(): int {
        return $this->colorP;
    }
    public function setColor_1(int $color): void {
        $this->colorP = $color;
    }
    public function paint_1(dynamic $graphics): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_ColorFillBasePaintable(): void {
    \org\allbinary\game\paint\ColorFillBasePaintable::jclinit();
}

