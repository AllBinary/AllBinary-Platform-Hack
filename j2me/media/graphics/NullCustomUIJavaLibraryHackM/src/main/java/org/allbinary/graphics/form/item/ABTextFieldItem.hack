// Generated Code Do Not Modify
namespace org\allbinary\graphics\form\item;

class ABTextFieldItem extends \org\allbinary\graphics\form\item\ABTextItem {
    public dynamic $font = null;
    public static bool $jci_ABTextFieldItem = false;

    public static function jclinit(): void {
        if (self::$jci_ABTextFieldItem) {
            return;
        }
        self::$jci_ABTextFieldItem = true;
    }

    public function initFields_ABTextFieldItem(): this {
        return $this;
    }
    public function jinit_ABTextFieldItem_10(dynamic $canvas, dynamic $visitor, dynamic $label, dynamic $value, int $maxSize, int $layout, dynamic $altText, dynamic $font, dynamic $backgroundBasicColor, dynamic $foregroundBasicColor): this {
        $this->jinit_ABTextItem_5($label, $layout, $altText, $backgroundBasicColor, $foregroundBasicColor);
        $this->initFields_ABTextFieldItem();
        $this->font = $font;
        return $this;
    }
    public function getLabel_0(): dynamic {
        return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
    }
    public function setLabel_1(dynamic $label): void {
    }
    public function getString_0(): dynamic {
        return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
    }
    public function setString_1(dynamic $string): void {
    }
    public function setFocus_1(bool $state): void {
    }
    public function getFontHeight_0(): int {
        return $this->font->getHeight_0();
    }
    public function setBackgroundBasicColorP_1(dynamic $basicColor): void {
    }
    public function setForegroundBasicColorP_1(dynamic $basicColor): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_ABTextFieldItem(): void {
    \org\allbinary\graphics\form\item\ABTextFieldItem::jclinit();
}

