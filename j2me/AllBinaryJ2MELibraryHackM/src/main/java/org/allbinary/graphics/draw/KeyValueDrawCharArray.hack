// Generated Code Do Not Modify
namespace org\allbinary\graphics\draw;

class KeyValueDrawCharArray extends \java\lang\Object_ implements \org\allbinary\graphics\font\UpdateMyFontInterface {
    public dynamic $myFontProcessor = null;
    public dynamic $LABEL = null;
    public int $labelX = 0;
    public int $valueX = 0;
    public dynamic $value = null;
    public int $len = 0;
    public static bool $jci_KeyValueDrawCharArray = false;

    public static function jclinit(): void {
        if (self::$jci_KeyValueDrawCharArray) {
            return;
        }
        self::$jci_KeyValueDrawCharArray = true;
    }

    public function initFields_KeyValueDrawCharArray(): this {
        $this->myFontProcessor = (new \org\allbinary\graphics\font\UpdateMyFontProcessor())->jinit_UpdateMyFontProcessor_1($this);
        $this->value = \org\allbinary\logic\java\character\CharArrayFactory::getInstance_0()->getZeroCharArray_0();
        return $this;
    }
    public function jinit_KeyValueDrawCharArray_2(dynamic $label, int $x): this {
        $this->jinit_Object_0();
        $this->initFields_KeyValueDrawCharArray();
        $this->LABEL = $label;
        $this->labelX = $x;
        return $this;
    }
    public function updateMeasurement_1(dynamic $graphics): void {
        $labelWidth = \JR::i32($graphics->getFont_0()->stringWidth_1($this->LABEL) - \JS::length_0($this->LABEL));
        $this->valueX = \JR::i32($labelWidth + $this->labelX);
        $this->myFontProcessor = \org\allbinary\graphics\font\MyFontProcessor::getInstance_0();
    }
    public function paint_2(dynamic $graphics, int $y): void {
        $this->myFontProcessor->process_1($graphics);
        $graphics->drawString_4($this->LABEL, $this->labelX, $y, 0);
        $graphics->drawChars_6($this->value, 0, $this->len, $this->valueX, $y, 0);
    }
    public function update_2(dynamic $value, int $len): void {
        $this->value = $value;
        $this->len = $len;
    }
}

<<__DynamicallyCallable>>
function jclinit_KeyValueDrawCharArray(): void {
    \org\allbinary\graphics\draw\KeyValueDrawCharArray::jclinit();
}

