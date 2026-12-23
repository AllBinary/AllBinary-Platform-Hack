// Generated Code Do Not Modify
namespace org\allbinary\game\paint;

class FullScreenPaintable extends \org\allbinary\graphics\paint\Paintable implements \org\allbinary\graphics\font\UpdateMyFontInterface {
    public dynamic $displayInfo = null;
    public dynamic $myFontProcessor = null;
    public dynamic $FULLSCREEN_TEXT = null;
    public int $anchor = 0;
    public int $Y = 0;
    public int $beginWidth = 0;
    public static bool $jci_FullScreenPaintable = false;

    public static function jclinit(): void {
        if (self::$jci_FullScreenPaintable) {
            return;
        }
        self::$jci_FullScreenPaintable = true;
    }

    public function initFields_FullScreenPaintable(): this {
        $this->displayInfo = \org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0();
        $this->myFontProcessor = (new \org\allbinary\graphics\font\UpdateMyFontProcessor())->jinit_UpdateMyFontProcessor_1($this);
        $this->FULLSCREEN_TEXT = 'F11 - Toggle Fullscreen';
        $this->anchor = \org\allbinary\graphics\Anchor::$TOP_LEFT;
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return (new \org\allbinary\game\paint\FullScreenPaintable())->jinit_FullScreenPaintable_0();
    }
    public function jinit_FullScreenPaintable_0(): this {
        $this->jinit_Paintable_0();
        $this->initFields_FullScreenPaintable();
        return $this;
    }
    public function updateMeasurement_1(dynamic $graphics): void {
        $font = $graphics->getFont_0();
        $this->Y = \JR::i32(4 * $font->getHeight_0());
        $this->beginWidth = (\JR::shr($font->stringWidth_1($this->FULLSCREEN_TEXT), 1));
        $this->myFontProcessor = \org\allbinary\graphics\font\MyFontProcessor::getInstance_0();
    }
    public function paint_1(dynamic $graphics): void {
        $this->myFontProcessor->process_1($graphics);
        $halfWidth = $this->displayInfo->getLastHalfWidth_0();
        $height = $this->displayInfo->getLastHeight_0();
        $graphics->drawString_4($this->FULLSCREEN_TEXT, \JR::i32($halfWidth - $this->beginWidth), \JR::i32($height - $this->Y), $this->anchor);
    }
}

<<__DynamicallyCallable>>
function jclinit_FullScreenPaintable(): void {
    \org\allbinary\game\paint\FullScreenPaintable::jclinit();
}

