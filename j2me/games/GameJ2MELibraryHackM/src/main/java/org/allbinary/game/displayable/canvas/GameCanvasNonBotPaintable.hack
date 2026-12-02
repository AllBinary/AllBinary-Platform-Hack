// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class GameCanvasNonBotPaintable extends \org\allbinary\graphics\paint\Paintable {
    public dynamic $gameCanvas = null;
    public static bool $jci_GameCanvasNonBotPaintable = false;

    public static function jclinit(): void {
        if (self::$jci_GameCanvasNonBotPaintable) {
            return;
        }
        self::$jci_GameCanvasNonBotPaintable = true;
    }

    public function initFields_GameCanvasNonBotPaintable(): this {
        return $this;
    }
    public function jinit_GameCanvasNonBotPaintable_1(dynamic $gameCanvas): this {
        $this->jinit_Paintable_0();
        $this->initFields_GameCanvasNonBotPaintable();
        $this->gameCanvas = $gameCanvas;
        return $this;
    }
    public function paint_1(dynamic $graphics): void {
        $this->gameCanvas->nonBotPaint_1($graphics);
    }
}

<<__DynamicallyCallable>>
function jclinit_GameCanvasNonBotPaintable(): void {
    \org\allbinary\game\displayable\canvas\GameCanvasNonBotPaintable::jclinit();
}

