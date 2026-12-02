// Generated Code Do Not Modify
namespace org\allbinary\graphics\paint;

class SimpleTextPaintable extends \org\allbinary\graphics\paint\Paintable implements \org\allbinary\graphics\font\UpdateMyFontInterface {
    public dynamic $displayInfoSingleton = null;
    public dynamic $updateMyFontProcessor = null;
    public dynamic $myFontProcessor = null;
    public dynamic $text = null;
    public dynamic $basicColor = null;
    public int $topScoresWidth = 0;
    public int $fontHeight = 0;
    public int $anchor = 0;
    public static bool $jci_SimpleTextPaintable = false;

    public static function jclinit(): void {
        if (self::$jci_SimpleTextPaintable) {
            return;
        }
        self::$jci_SimpleTextPaintable = true;
    }

    public function initFields_SimpleTextPaintable(): this {
        $this->displayInfoSingleton = \org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0();
        $this->updateMyFontProcessor = (new \org\allbinary\graphics\font\UpdateMyFontProcessor())->jinit_UpdateMyFontProcessor_1($this);
        $this->myFontProcessor = $this->updateMyFontProcessor;
        $this->topScoresWidth = 0;
        $this->fontHeight = 0;
        $this->anchor = \org\allbinary\graphics\Anchor::$TOP_LEFT;
        return $this;
    }
    public function jinit_SimpleTextPaintable_2(dynamic $text, dynamic $basicColor): this {
        $this->jinit_Paintable_0();
        $this->initFields_SimpleTextPaintable();
        $this->text = $text;
        $this->basicColor = $basicColor;
        return $this;
    }
    public function updateMeasurement_1(dynamic $graphics): void {
        $font = $graphics->getFont_0();
        $this->topScoresWidth = (\JR::shr($font->stringWidth_1($this->text), 1));
        $this->fontHeight = $font->getHeight_0();
        $this->myFontProcessor = \org\allbinary\graphics\font\MyFontProcessor::getInstance_0();
    }
    public function paint_1(dynamic $graphics): void {
        $this->myFontProcessor->process_1($graphics);
        $width = $this->displayInfoSingleton->getLast_0()->a[$this->displayInfoSingleton->WIDTH];
        $graphics->setColor_1($this->getBasicColorP_0()->intValue_0());
        $graphics->drawString_4($this->text, \JR::i32((\JR::shr($width, 1)) - $this->topScoresWidth), $this->fontHeight, $this->anchor);
    }
    public function setBasicColorP_1(dynamic $basicColor): void {
        $this->basicColor = $basicColor;
    }
    public function getBasicColorP_0(): dynamic {
        return $this->basicColor;
    }
    public function setText_1(dynamic $text): void {
        $this->text = $text;
        $this->myFontProcessor = $this->updateMyFontProcessor;
    }
    public function getText_0(): dynamic {
        return $this->text;
    }
}

<<__DynamicallyCallable>>
function jclinit_SimpleTextPaintable(): void {
    \org\allbinary\graphics\paint\SimpleTextPaintable::jclinit();
}

