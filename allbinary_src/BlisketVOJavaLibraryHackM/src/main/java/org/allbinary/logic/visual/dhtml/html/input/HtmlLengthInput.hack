// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\dhtml\html\input;

class HtmlLengthInput extends \org\allbinary\logic\visual\dhtml\html\input\HtmlValueInput {
    public dynamic $MAXLENGTH = null;
    public dynamic $SIZE = null;
    public dynamic $length = null;
    public dynamic $size = null;
    public static bool $jci_HtmlLengthInput = false;

    public static function jclinit(): void {
        if (self::$jci_HtmlLengthInput) {
            return;
        }
        self::$jci_HtmlLengthInput = true;
    }

    public function initFields_HtmlLengthInput(): this {
        $this->MAXLENGTH = 'MAXLENGTH';
        $this->SIZE = 'SIZE';
        return $this;
    }
    public function jinit_HtmlLengthInput_5(dynamic $before, dynamic $type, dynamic $name, dynamic $value, dynamic $after): this {
        $this->jinit_HtmlValueInput_5($before, $type, $name, $value, $after);
        $this->initFields_HtmlLengthInput();
        return $this;
    }
    public function setMaxLength_1(dynamic $length): void {
        \JR::alen($this) = \JR::newString(\JN::toString_0($length));
        $this->addAttribute_2($this->MAXLENGTH, \JR::alen($this));
    }
    public function setSize_1(dynamic $size): void {
        $this->size = \JR::newString(\JN::toString_0($size));
        $this->addAttribute_2($this->MAXLENGTH, $this->size);
    }
}

<<__DynamicallyCallable>>
function jclinit_HtmlLengthInput(): void {
    \org\allbinary\logic\visual\dhtml\html\input\HtmlLengthInput::jclinit();
}

