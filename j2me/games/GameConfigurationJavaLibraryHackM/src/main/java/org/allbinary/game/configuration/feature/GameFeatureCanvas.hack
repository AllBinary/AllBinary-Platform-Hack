// Generated Code Do Not Modify
namespace org\allbinary\game\configuration\feature;

class GameFeatureCanvas extends \javax\microedition\lcdui\Canvas {
    public static bool $jci_GameFeatureCanvas = false;

    public static function jclinit(): void {
        if (self::$jci_GameFeatureCanvas) {
            return;
        }
        self::$jci_GameFeatureCanvas = true;
    }

    public function initFields_GameFeatureCanvas(): this {
        return $this;
    }
    public function jinit_GameFeatureCanvas_0(): this {
        $this->jinit_Canvas_0();
        $this->initFields_GameFeatureCanvas();
        return $this;
    }
    public function paint_1(dynamic $graphics): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_GameFeatureCanvas(): void {
    \org\allbinary\game\configuration\feature\GameFeatureCanvas::jclinit();
}

