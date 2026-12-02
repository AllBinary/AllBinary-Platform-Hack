// Generated Code Do Not Modify
namespace org\allbinary\game\paint;

class AboutPaintable extends \org\allbinary\graphics\paint\Paintable implements \org\allbinary\graphics\font\UpdateMyFontInterface {
    public dynamic $displayInfoSingleton = null;
    public dynamic $ABOUT = null;
    public dynamic $info = null;
    public dynamic $developers = null;
    public dynamic $paintableArray = null;
    public dynamic $myFontProcessor = null;
    public int $charHeight = 0;
    public int $aboutBeginWidth = 0;
    public dynamic $infoBeginWidth = null;
    public dynamic $developersBeginWidth = null;
    public int $anchor = 0;
    public static bool $jci_AboutPaintable = false;

    public static function jclinit(): void {
        if (self::$jci_AboutPaintable) {
            return;
        }
        self::$jci_AboutPaintable = true;
    }

    public function initFields_AboutPaintable(): this {
        $this->displayInfoSingleton = \org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0();
        $this->ABOUT = \org\allbinary\graphics\displayable\CanvasStrings::getInstance_0()->ABOUT;
        $this->paintableArray = \JR::arr(vec[$this]);
        $this->myFontProcessor = (new \org\allbinary\graphics\font\UpdateMyFontProcessor())->jinit_UpdateMyFontProcessor_1($this);
        $this->anchor = \org\allbinary\graphics\Anchor::$TOP_LEFT;
        return $this;
    }
    public static function getInstance_2(dynamic $info, dynamic $developers): dynamic {
        return (new \org\allbinary\game\paint\AboutPaintable())->jinit_AboutPaintable_2($info, $developers);
    }
    public function jinit_AboutPaintable_2(dynamic $info, dynamic $developers): this {
        $this->jinit_Paintable_0();
        $this->initFields_AboutPaintable();
        $this->info = $info;
        $this->infoBeginWidth = \JR::newArray(\JR::alen($this->info), 0);
        $this->developers = $developers;
        $this->developersBeginWidth = \JR::newArray(\JR::alen($this->developers), 0);
        return $this;
    }
    public function updateMeasurement_1(dynamic $graphics): void {
        $font = $graphics->getFont_0();
        $this->charHeight = $font->getHeight_0();
        $this->aboutBeginWidth = (\JR::shr($font->stringWidth_1($this->ABOUT), 1));
        $infoSize = \JR::alen($this->info);
        $index = 0;
        for (; ($index < $infoSize); $index = \JR::i32($index + 1)) {
            $this->infoBeginWidth->a[$index] = (\JR::shr($font->stringWidth_1($this->info->a[$index]), 1));
        }
        $size = \JR::alen($this->developers);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $this->developersBeginWidth->a[$index] = (\JR::shr($font->stringWidth_1($this->developers->a[$index]), 1));
        }
        $this->myFontProcessor = \org\allbinary\graphics\font\MyFontProcessor::getInstance_0();
    }
    public function getPaintableArrayInstance_0(): dynamic {
        return $this->paintableArray;
    }
    public function paint_1(dynamic $graphics): void {
        $this->myFontProcessor->process_1($graphics);
        $halfWidth = $this->displayInfoSingleton->getLastHalfWidth_0();
        $graphics->drawString_4($this->ABOUT, \JR::i32($halfWidth - $this->aboutBeginWidth), \JR::i32(2 * $this->charHeight), $this->anchor);
        $infoSize = \JR::alen($this->info);
        $index = 0;
        for (; ($index < $infoSize); $index = \JR::i32($index + 1)) {
            $graphics->drawString_4($this->info->a[$index], \JR::i32($halfWidth - $this->infoBeginWidth->a[$index]), \JR::i32((\JR::i32(4 + $index)) * $this->charHeight), $this->anchor);
        }
        $size = \JR::alen($this->developers);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $graphics->drawString_4($this->developers->a[$index], \JR::i32($halfWidth - $this->developersBeginWidth->a[$index]), \JR::i32((\JR::i32(\JR::i32(5 + $infoSize) + $index)) * $this->charHeight), $this->anchor);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_AboutPaintable(): void {
    \org\allbinary\game\paint\AboutPaintable::jclinit();
}

