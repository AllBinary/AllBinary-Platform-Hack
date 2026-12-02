// Generated Code Do Not Modify
namespace org\allbinary\game\paint;

class ColorFillPaintable extends \org\allbinary\game\paint\ColorFillBasePaintable {
    public dynamic $displayInfoSingleton = null;
    public static bool $jci_ColorFillPaintable = false;

    public static function jclinit(): void {
        if (self::$jci_ColorFillPaintable) {
            return;
        }
        self::$jci_ColorFillPaintable = true;
    }

    public function initFields_ColorFillPaintable(): this {
        $this->displayInfoSingleton = \org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0();
        return $this;
    }
    public function jinit_ColorFillPaintable_1(dynamic $basicColor): this {
        $this->jinit_ColorFillBasePaintable_1($basicColor);
        $this->initFields_ColorFillPaintable();
        return $this;
    }
    public function paint_1(dynamic $graphics): void {
        $graphics->setColor_1($this->colorP);
        $graphics->fillRect_4(0, 0, $this->displayInfoSingleton->getLastWidth_0(), $this->displayInfoSingleton->getLastHeight_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_ColorFillPaintable(): void {
    \org\allbinary\game\paint\ColorFillPaintable::jclinit();
}

