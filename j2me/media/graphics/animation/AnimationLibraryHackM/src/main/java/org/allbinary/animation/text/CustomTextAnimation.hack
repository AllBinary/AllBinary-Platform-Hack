// Generated Code Do Not Modify
namespace org\allbinary\animation\text;

class CustomTextAnimation extends \org\allbinary\animation\text\TextAnimation implements \org\allbinary\animation\text\TextInterface {
    public dynamic $fontDebugFactory = null;
    public int $fontSize = 0;
    public dynamic $font = null;
    public dynamic $lastText = null;
    public bool $hasChanged = false;
    public int $textWidth = 0;
    public static bool $jci_CustomTextAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_CustomTextAnimation) {
            return;
        }
        self::$jci_CustomTextAnimation = true;
    }

    public function initFields_CustomTextAnimation(): this {
        $this->fontDebugFactory = \org\allbinary\graphics\font\FontDebugFactory::getInstance_0();
        $this->lastText = \org\allbinary\logic\string\StringUtil::getInstance_0()->INIT_STRING;
        $this->hasChanged = true;
        return $this;
    }
    public function jinit_CustomTextAnimation_3(dynamic $text, int $fontSize, dynamic $animationBehavior): this {
        $this->jinit_TextAnimation_2($text, $animationBehavior);
        $this->initFields_CustomTextAnimation();
        $this->fontSize = $fontSize;
        $this->font = \javax\microedition\lcdui\Font::getFont_3(\javax\microedition\lcdui\Font::$FACE_SYSTEM, \javax\microedition\lcdui\Font::$STYLE_PLAIN, $fontSize);
        return $this;
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        $this->myFontProcessor->process_1($graphics);
        $existingFont = $graphics->getFont_0();
        $this->fontDebugFactory->setFont_2($this->font, $graphics);
        parent::paintXYNoUpdate_3($graphics, $x, $y);
        $this->fontDebugFactory->setFont_2($existingFont, $graphics);
    }
    public function setScale_2(num $scaleX, num $scaleY): void {
        if (($scaleX != $scaleY)) {
            throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
        }
        $this->hasChanged = true;
        $this->font = \javax\microedition\lcdui\Font::getFont_3(\javax\microedition\lcdui\Font::$FACE_SYSTEM, \javax\microedition\lcdui\Font::$STYLE_PLAIN, \JR::d2i((\JR::f32(\JR::f32($this->fontSize) * $scaleX))));
    }
    public function setTextWithOnMeasure_2(dynamic $text, dynamic $textChangeListener): void {
        parent::setTextWithOnMeasure_2($text, $textChangeListener);
    }
    public function setText_1(dynamic $text): void {
        if (($this->lastText !== $text)) {
            $this->hasChanged = true;
            $this->lastText = $text;
            parent::setText_1($text);
        }
    }
    public function getText_0(): dynamic {
        return $this->lastText;
    }
    public function getWidth_0(): int {
        if ($this->hasChanged) {
            $this->textWidth = $this->font->stringWidth_1($this->textArrayP->a[0]);
            $this->hasChanged = false;
        }
        return $this->textWidth;
    }
    public function getFontHeight_0(): int {
        return $this->font->getHeight_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_CustomTextAnimation(): void {
    \org\allbinary\animation\text\CustomTextAnimation::jclinit();
}

