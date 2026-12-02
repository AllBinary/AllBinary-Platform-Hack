// Generated Code Do Not Modify
namespace org\allbinary\game\layer\item;

class RTSLayerTextAnimation extends \org\allbinary\animation\Animation implements \org\allbinary\graphics\font\UpdateMyFontInterface {
    public dynamic $image = null;
    public dynamic $text = null;
    public dynamic $myFontProcessor = null;
    public int $fontHeight = 0;
    public static bool $jci_RTSLayerTextAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_RTSLayerTextAnimation) {
            return;
        }
        self::$jci_RTSLayerTextAnimation = true;
    }

    public function initFields_RTSLayerTextAnimation(): this {
        $this->myFontProcessor = (new \org\allbinary\graphics\font\UpdateMyFontProcessor())->jinit_UpdateMyFontProcessor_1($this);
        $this->fontHeight = 0;
        return $this;
    }
    public function jinit_RTSLayerTextAnimation_2(dynamic $text, dynamic $image): this {
        $this->jinit_Animation_0();
        $this->initFields_RTSLayerTextAnimation();
        $this->text = $text;
        $this->image = $image;
        return $this;
    }
    public function updateMeasurement_1(dynamic $graphics): void {
        $font = $graphics->getFont_0();
        $this->fontHeight = $font->getHeight_0();
        $this->myFontProcessor = \org\allbinary\graphics\font\MyFontProcessor::getInstance_0();
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        $this->myFontProcessor->process_1($graphics);
        parent::paintXY_3($graphics, $x, $y);
        $adjustedCostY = \JR::i32($this->image->getHeight_0() - $this->fontHeight);
        $graphics->drawString_4($this->text, $x, \JR::i32($y + $adjustedCostY), 0);
    }
}

<<__DynamicallyCallable>>
function jclinit_RTSLayerTextAnimation(): void {
    \org\allbinary\game\layer\item\RTSLayerTextAnimation::jclinit();
}

