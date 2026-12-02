// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\dhtml\html\input;

class HtmlValueInput extends \org\allbinary\logic\visual\dhtml\html\input\HtmlInput {
    public dynamic $value = null;
    public dynamic $VALUE = null;
    public static bool $jci_HtmlValueInput = false;

    public static function jclinit(): void {
        if (self::$jci_HtmlValueInput) {
            return;
        }
        self::$jci_HtmlValueInput = true;
    }

    public function initFields_HtmlValueInput(): this {
        $this->VALUE = 'VALUE';
        return $this;
    }
    public function jinit_HtmlValueInput_5(dynamic $before, dynamic $type, dynamic $name, dynamic $value, dynamic $after): this {
        $this->jinit_HtmlInput_4($before, $type, $name, $after);
        $this->initFields_HtmlValueInput();
        $stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        $this->value = $stringUtil->EMPTY_STRING;
        $this->addAttribute_2($this->VALUE, $value);
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_HtmlValueInput(): void {
    \org\allbinary\logic\visual\dhtml\html\input\HtmlValueInput::jclinit();
}

