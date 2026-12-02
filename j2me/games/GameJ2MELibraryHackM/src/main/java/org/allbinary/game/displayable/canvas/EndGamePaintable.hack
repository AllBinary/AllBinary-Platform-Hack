// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class EndGamePaintable extends \org\allbinary\graphics\paint\Paintable {
    public dynamic $gameCanvas = null;
    public static bool $jci_EndGamePaintable = false;

    public static function jclinit(): void {
        if (self::$jci_EndGamePaintable) {
            return;
        }
        self::$jci_EndGamePaintable = true;
    }

    public function initFields_EndGamePaintable(): this {
        return $this;
    }
    public function jinit_EndGamePaintable_1(dynamic $gameCanvas): this {
        $this->jinit_Paintable_0();
        $this->initFields_EndGamePaintable();
        $this->gameCanvas = $gameCanvas;
        return $this;
    }
    public function paint_1(dynamic $graphics): void {
        $this->gameCanvas->paintGameOver_1($graphics);
    }
}

<<__DynamicallyCallable>>
function jclinit_EndGamePaintable(): void {
    \org\allbinary\game\displayable\canvas\EndGamePaintable::jclinit();
}

