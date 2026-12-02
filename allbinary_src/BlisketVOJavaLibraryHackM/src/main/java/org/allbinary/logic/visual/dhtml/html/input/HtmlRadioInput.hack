// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\dhtml\html\input;

class HtmlRadioInput extends \org\allbinary\logic\visual\dhtml\html\input\HtmlValueInput {
    public dynamic $CHECKED = null;
    public static bool $jci_HtmlRadioInput = false;

    public static function jclinit(): void {
        if (self::$jci_HtmlRadioInput) {
            return;
        }
        self::$jci_HtmlRadioInput = true;
    }

    public function initFields_HtmlRadioInput(): this {
        $this->CHECKED = 'checked';
        return $this;
    }
    public function jinit_HtmlRadioInput_4(dynamic $before, dynamic $name, dynamic $value, dynamic $after): this {
        $this->jinit_HtmlValueInput_5($before, \org\allbinary\logic\visual\dhtml\html\input\HtmlInputData::getInstance_0()->RADIO, $name, $value, $after);
        $this->initFields_HtmlRadioInput();
        return $this;
    }
    public function setSelected_0(): void {
        parent::addAttribute_2($this->CHECKED, \org\allbinary\logic\java\bool\BooleanFactory::getInstance_0()->TRUE_STRING);
    }
}

<<__DynamicallyCallable>>
function jclinit_HtmlRadioInput(): void {
    \org\allbinary\logic\visual\dhtml\html\input\HtmlRadioInput::jclinit();
}

