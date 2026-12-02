// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\dhtml\html;

class HtmlForm extends \java\lang\Object_ {
    public dynamic $FORMBEGIN = null;
    public dynamic $END = null;
    public dynamic $FORMEND = null;
    public dynamic $ACTION = null;
    public dynamic $GET = null;
    public dynamic $POST = null;
    public dynamic $METHODS = null;
    public dynamic $METHOD = null;
    public dynamic $method = null;
    public dynamic $action = null;
    public dynamic $inputs = null;
    public static bool $jci_HtmlForm = false;

    public static function jclinit(): void {
        if (self::$jci_HtmlForm) {
            return;
        }
        self::$jci_HtmlForm = true;
    }

    public function initFields_HtmlForm(): this {
        $this->FORMBEGIN = '<form ';
        $this->END = '>';
        $this->FORMEND = '</form>';
        $this->ACTION = "ACTION=\"";
        $this->GET = "GET\"";
        $this->POST = "POST\"";
        $this->METHODS = \JR::arr(vec[$this->GET, $this->POST]);
        $this->METHOD = "METHOD=\"";
        return $this;
    }
    public function jinit_HtmlForm_1(dynamic $action): this {
        $this->jinit_Object_0();
        $this->initFields_HtmlForm();
        $this->action = $action;
        $this->inputs = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public function setPost_0(): void {
        $this->method = $this->POST;
    }
    public function setGet_0(): void {
        $this->method = $this->GET;
    }
    public function addInput_1(dynamic $htmlInput): void {
        $this->inputs->add_1($htmlInput);
    }
    public function addTable_1(dynamic $htmlTable): void {
        $this->inputs->add_1($htmlTable);
    }
    public function toString_0(): dynamic {
        $stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        $result = $stringUtil->EMPTY_STRING;
        $inputArray = $this->inputs->toArray_0();
        $inputSize = \JR::alen($inputArray);
        $result = $this->FORMBEGIN;
        $result = (\JR::str($result) . \JR::s($this->METHOD));
        $result = (\JR::str($result) . \JR::s($this->method));
        $result = (\JR::str($result) . "\" ");
        $result = (\JR::str($result) . \JR::s($this->ACTION));
        $result = (\JR::str($result) . \JR::s($this->action));
        $result = (\JR::str($result) . "\" ");
        $result = (\JR::str($result) . \JR::s($this->END));
        $i = 0;
        for (; ($i < $inputSize); $i = \JR::i32($i + 1)) {
            $result = (\JR::str($result) . \JR::s(\JV::toString_0($inputArray->a[$i])));
            $result = (\JR::str($result) . ' ');
        }
        $result = (\JR::str($result) . \JR::s($this->FORMEND));
        return $result;
    }
}

<<__DynamicallyCallable>>
function jclinit_HtmlForm(): void {
    \org\allbinary\logic\visual\dhtml\html\HtmlForm::jclinit();
}

