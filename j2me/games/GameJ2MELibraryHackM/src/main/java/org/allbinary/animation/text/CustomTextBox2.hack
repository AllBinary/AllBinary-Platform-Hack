// Generated Code Do Not Modify
namespace org\allbinary\animation\text;

class CustomTextBox2 extends \org\allbinary\graphics\form\item\CustomTextBox {
    public static bool $jci_CustomTextBox2 = false;

    public static function jclinit(): void {
        if (self::$jci_CustomTextBox2) {
            return;
        }
        self::$jci_CustomTextBox2 = true;
    }

    public function initFields_CustomTextBox2(): this {
        return $this;
    }
    public function jinit_CustomTextBox2_8(dynamic $cmdListener, dynamic $label, dynamic $text, int $maxSize, int $constraints, dynamic $font, dynamic $backgroundBasicColor, dynamic $foregroundBasicColor): this {
        $this->jinit_CustomTextBox_8($cmdListener, $label, $text, $maxSize, $constraints, $font, $backgroundBasicColor, $foregroundBasicColor);
        $this->initFields_CustomTextBox2();
        $this->getTextFieldItem_0()->setFocus_1(true);
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_CustomTextBox2(): void {
    \org\allbinary\animation\text\CustomTextBox2::jclinit();
}

