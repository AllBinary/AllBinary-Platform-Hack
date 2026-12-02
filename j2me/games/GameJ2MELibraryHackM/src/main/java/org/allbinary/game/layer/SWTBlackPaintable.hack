// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class SWTBlackPaintable extends \org\allbinary\graphics\paint\Paintable {
    public dynamic $basicSetColorUtil = null;
    public dynamic $BLACK = null;
    public static bool $jci_SWTBlackPaintable = false;

    public static function jclinit(): void {
        if (self::$jci_SWTBlackPaintable) {
            return;
        }
        self::$jci_SWTBlackPaintable = true;
    }

    public function initFields_SWTBlackPaintable(): this {
        $this->basicSetColorUtil = \org\allbinary\graphics\color\BasicColorSetUtil::getInstance_0();
        $this->BLACK = \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->BLACK;
        return $this;
    }

    public function jinit_SWTBlackPaintable_0(): this {
        $this->jinit_Paintable_0();
        $this->initFields_SWTBlackPaintable();
        return $this;
    }
    public function paint_1(dynamic $graphics): void {
        $this->basicSetColorUtil->setBasicColorP_2($graphics, $this->BLACK);
    }
}

<<__DynamicallyCallable>>
function jclinit_SWTBlackPaintable(): void {
    \org\allbinary\game\layer\SWTBlackPaintable::jclinit();
}

