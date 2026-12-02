// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class BasicPaintablesCanvas extends \org\allbinary\game\displayable\canvas\GameCommandCanvas {
    public dynamic $paintableArray = null;
    public dynamic $colorFillPaintable = null;
    public static bool $jci_BasicPaintablesCanvas = false;

    public static function jclinit(): void {
        if (self::$jci_BasicPaintablesCanvas) {
            return;
        }
        self::$jci_BasicPaintablesCanvas = true;
    }

    public function initFields_BasicPaintablesCanvas(): this {
        return $this;
    }
    public function jinit_BasicPaintablesCanvas_4(dynamic $cmdListener, dynamic $name, dynamic $allBinaryGameLayerManager, dynamic $paintableArray): this {
        $this->jinit_GameCommandCanvas_4($cmdListener, $name, $allBinaryGameLayerManager->getBackgroundBasicColor_0(), $allBinaryGameLayerManager->getForegroundBasicColor_0());
        $this->initFields_BasicPaintablesCanvas();
        $this->paintableArray = $paintableArray;
        $this->colorFillPaintable = \org\allbinary\game\paint\ColorFillPaintableFactory::getInstance_0()->getInstance_2($allBinaryGameLayerManager->getBackgroundBasicColor_0(), false);
        return $this;
    }
    public function paint_1(dynamic $graphics): void {
        $this->colorFillPaintable->paint_1($graphics);
        $graphics->setColor_1($this->foregroundColor);
        $index = \JR::i32(\JR::alen($this->paintableArray) - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $this->paintableArray->a[$index]->paint_1($graphics);
        }
        parent::paint_1($graphics);
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicPaintablesCanvas(): void {
    \org\allbinary\game\displayable\canvas\BasicPaintablesCanvas::jclinit();
}

