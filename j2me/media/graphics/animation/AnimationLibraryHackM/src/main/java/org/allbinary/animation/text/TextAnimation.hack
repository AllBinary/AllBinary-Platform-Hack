// Generated Code Do Not Modify
namespace org\allbinary\animation\text;

class TextAnimation extends \org\allbinary\animation\IndexedAnimation implements \org\allbinary\graphics\font\UpdateMyFontInterface {
    public dynamic $updateMyFontProcessor = null;
    public dynamic $myFontProcessor = null;
    public dynamic $textArrayP = null;
    public int $anchor = 0;
    public int $fontHeight = 0;
    public int $offsetY = 0;
    public dynamic $textChangeListener = null;
    public static bool $jci_TextAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_TextAnimation) {
            return;
        }
        self::$jci_TextAnimation = true;
    }

    public function initFields_TextAnimation(): this {
        $this->updateMyFontProcessor = (new \org\allbinary\graphics\font\UpdateMyFontProcessor())->jinit_UpdateMyFontProcessor_1($this);
        $this->myFontProcessor = $this->updateMyFontProcessor;
        $this->textArrayP = \org\allbinary\logic\string\StringUtil::getInstance_0()->ONE_EMPTY_STRING_ARRAY;
        $this->anchor = \org\allbinary\graphics\Anchor::$TOP_LEFT;
        $this->fontHeight = 0;
        $this->offsetY = 0;
        $this->textChangeListener = \org\allbinary\animation\text\TextChangeListener::getInstance_0();
        return $this;
    }
    public function jinit_TextAnimation_2(dynamic $text, dynamic $animationBehavior): this {
        $this->jinit_IndexedAnimation_1($animationBehavior);
        $this->initFields_TextAnimation();
        $this->setText_1($text);
        return $this;
    }
    public function updateMeasurement_1(dynamic $graphics): void {
        $font = $graphics->getFont_0();
        $this->fontHeight = $font->getHeight_0();
        $adjustedFontHeight = \JR::d2i((-((((float) ($this->fontHeight)) * 2.00))));
        $this->offsetY = (\org\allbinary\graphics\threed\SWTJOGLProcessor::getInstance_0()->isJOGL_0() ? $adjustedFontHeight : 0);
        $this->textChangeListener->onMeasure_0();
        $this->textChangeListener = \org\allbinary\animation\text\TextChangeListener::getInstance_0();
        $this->myFontProcessor = \org\allbinary\graphics\font\MyFontProcessor::getInstance_0();
    }
    public function nextFrame_0(): void {
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        $this->myFontProcessor->process_1($graphics);
        $this->paintXYNoUpdate_3($graphics, $x, $y);
    }
    public function paintXYNoUpdate_3(dynamic $graphics, int $x, int $y): void {
        $this->basicSetColorUtil->setBasicColorP3_3($graphics, $this->getBasicColorP_0(), $this->getColor_0());
        $size = \JR::alen($this->textArrayP);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $graphics->drawString_4($this->textArrayP->a[$index], $x, \JR::i32(\JR::i32($y + $this->offsetY) + (\JR::i32($index * $this->fontHeight))), $this->anchor);
        }
    }
    public function setTextWithOnMeasure_2(dynamic $text, dynamic $textChangeListener): void {
        $this->setText_1($text);
        $this->textChangeListener = $textChangeListener;
    }
    public function setText_1(dynamic $text): void {
        $list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        if ((\JS::length_0($text) > 0)) {
            $index = 0;
            $startIndex = 0;
            $endIndex = 0;
            while (($index >= 0)) {
                $startIndex = $index;
                $index = \JS::indexOf_2($text, 10, $startIndex);
                $endIndex = $index;
                if (($index < 0)) {
                    $endIndex = \JS::length_0($text);
                }
                $list->add_1(\JS::substring_2($text, $startIndex, $endIndex));
                if (($index < 0)) {
                    break;
                }
                $index = \JR::i32($index + 1);
            }
        }
        if (($list->size_0() > 0)) {
            $textArray = \JR::newArray($list->size_0(), null);
            $size = $list->size_0();
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $textArray->a[$index] = $list->get_1($index);
            }
            $this->textArrayP = $textArray;
        } else {
            $this->textArrayP = \org\allbinary\logic\string\StringUtil::getInstance_0()->ONE_EMPTY_STRING_ARRAY;
        }
        $this->myFontProcessor = $this->updateMyFontProcessor;
    }
    public function getTextArray_0(): dynamic {
        return $this->textArrayP;
    }
    public function getFontHeight_0(): int {
        return $this->fontHeight;
    }
}

<<__DynamicallyCallable>>
function jclinit_TextAnimation(): void {
    \org\allbinary\animation\text\TextAnimation::jclinit();
}

