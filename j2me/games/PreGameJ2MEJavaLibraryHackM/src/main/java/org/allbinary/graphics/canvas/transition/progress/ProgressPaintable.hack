// Generated Code Do Not Modify
namespace org\allbinary\graphics\canvas\transition\progress;

class ProgressPaintable extends \org\allbinary\graphics\paint\Paintable {
    public dynamic $progressCanvas = null;
    public static bool $jci_ProgressPaintable = false;

    public static function jclinit(): void {
        if (self::$jci_ProgressPaintable) {
            return;
        }
        self::$jci_ProgressPaintable = true;
    }

    public function initFields_ProgressPaintable(): this {
        return $this;
    }
    public function jinit_ProgressPaintable_1(dynamic $progressCanvas): this {
        $this->jinit_Paintable_0();
        $this->initFields_ProgressPaintable();
        $this->progressCanvas = $progressCanvas;
        return $this;
    }
    public function paint_1(dynamic $graphics): void {
        $this->progressCanvas->paint2_1($graphics);
    }
}

<<__DynamicallyCallable>>
function jclinit_ProgressPaintable(): void {
    \org\allbinary\graphics\canvas\transition\progress\ProgressPaintable::jclinit();
}

