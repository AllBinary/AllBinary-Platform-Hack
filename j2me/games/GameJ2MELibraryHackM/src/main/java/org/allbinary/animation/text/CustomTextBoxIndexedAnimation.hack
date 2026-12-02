// Generated Code Do Not Modify
namespace org\allbinary\animation\text;

class CustomTextBoxIndexedAnimation extends \org\allbinary\animation\IndexedAnimation implements \org\allbinary\game\input\event\RawKeyEventListener, \org\allbinary\graphics\font\UpdateMyFontInterface, \org\allbinary\animation\text\TextInterface {
    public dynamic $customTextBox = null;
    public dynamic $lastText = null;
    public bool $hasChanged = false;
    public dynamic $textChangeListener = null;
    public static bool $jci_CustomTextBoxIndexedAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_CustomTextBoxIndexedAnimation) {
            return;
        }
        self::$jci_CustomTextBoxIndexedAnimation = true;
    }

    public function initFields_CustomTextBoxIndexedAnimation(): this {
        $this->lastText = \org\allbinary\logic\string\StringUtil::getInstance_0()->INIT_STRING;
        $this->hasChanged = true;
        $this->textChangeListener = \org\allbinary\animation\text\TextChangeListener::getInstance_0();
        return $this;
    }
    public function jinit_CustomTextBoxIndexedAnimation_1(dynamic $customTextBox): this {
        $this->jinit_IndexedAnimation_1(\org\allbinary\animation\AnimationBehavior::getInstance_0());
        $this->initFields_CustomTextBoxIndexedAnimation();
        $this->customTextBox = $customTextBox;
        return $this;
    }
    public function setBasicColorP_1(dynamic $basicColor): void {
        $this->customTextBox->getTextFieldItem_0()->setForegroundBasicColorP_1($basicColor);
    }
    public function setBackgroundBasicColorP_1(dynamic $basicColor): void {
        $this->customTextBox->getTextFieldItem_0()->setBackgroundBasicColorP_1($basicColor);
    }
    public function setTextWithOnMeasure_2(dynamic $text, dynamic $textChangeListener): void {
        $this->setText_1($text);
        $this->textChangeListener = $textChangeListener;
    }
    public function updateMeasurement_1(dynamic $graphics): void {
        $font = $graphics->getFont_0();
        $this->textChangeListener->onMeasure_0();
        $this->textChangeListener = \org\allbinary\animation\text\TextChangeListener::getInstance_0();
    }
    public function setText_1(dynamic $text): void {
        if (($this->lastText !== $text)) {
            $this->hasChanged = true;
            $this->lastText = $text;
            $this->customTextBox->getTextFieldItem_0()->setString_1($text);
        }
    }
    public function getText_0(): dynamic {
        return $this->customTextBox->getTextFieldItem_0()->getString_0();
    }
    public function onEventRaw_3(int $keyCode, int $deviceId, bool $repeated): void {
        $this->customTextBox->onEventRaw_3($keyCode, $deviceId, $repeated);
    }
    public function getFontHeight_0(): int {
        return $this->customTextBox->getTextFieldItem_0()->getFontHeight_0();
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        $this->customTextBox->paintXY_3($graphics, $x, $y);
    }
    public function paintThreedXYZ_4(dynamic $graphics, int $x, int $y, int $z): void {
    }
    public function getWidth_0(): int {
        return parent::getWidth_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_CustomTextBoxIndexedAnimation(): void {
    \org\allbinary\animation\text\CustomTextBoxIndexedAnimation::jclinit();
}

