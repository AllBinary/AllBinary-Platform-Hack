// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class GameCanvasPaintHelper extends \org\allbinary\graphics\paint\ProcessPaintable {
    public dynamic $gameCanvas = null;
    public static bool $jci_GameCanvasPaintHelper = false;

    public static function jclinit(): void {
        if (self::$jci_GameCanvasPaintHelper) {
            return;
        }
        self::$jci_GameCanvasPaintHelper = true;
    }

    public function initFields_GameCanvasPaintHelper(): this {
        return $this;
    }
    public function jinit_GameCanvasPaintHelper_1(dynamic $gameCanvas): this {
        $this->jinit_ProcessPaintable_0();
        $this->initFields_GameCanvasPaintHelper();
        $this->gameCanvas = $gameCanvas;
        return $this;
    }
    public function process_0(): void {
    }
    public function paint_1(dynamic $graphics): void {
        $this->gameCanvas->draw_1($graphics);
    }
}

<<__DynamicallyCallable>>
function jclinit_GameCanvasPaintHelper(): void {
    \org\allbinary\game\displayable\canvas\GameCanvasPaintHelper::jclinit();
}

