// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\dhtml\html\input;

class HtmlInput extends \org\allbinary\logic\visual\dhtml\html\HtmlTag {
    public dynamic $END = null;
    public dynamic $STARTINPUT = null;
    public dynamic $ENDINPUT = null;
    public dynamic $TYPE = null;
    public dynamic $NAME = null;
    public dynamic $before = null;
    public dynamic $type = null;
    public dynamic $name = null;
    public dynamic $after = null;
    public static bool $jci_HtmlInput = false;

    public static function jclinit(): void {
        if (self::$jci_HtmlInput) {
            return;
        }
        self::$jci_HtmlInput = true;
    }

    public function initFields_HtmlInput(): this {
        $this->END = '>';
        $this->STARTINPUT = '<INPUT ';
        $this->ENDINPUT = '</INPUT>';
        $this->TYPE = "TYPE=\"";
        $this->NAME = "NAME=\"";
        return $this;
    }
    public function jinit_HtmlInput_4(dynamic $before, dynamic $type, dynamic $name, dynamic $after): this {
        $this->jinit_HtmlTag_0();
        $this->initFields_HtmlInput();
        $this->before = $before;
        $this->type = $type;
        $this->name = $name;
        $this->after = $after;
        return $this;
    }
    public function toString_0(): dynamic {
        $stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        $result = $stringUtil->EMPTY_STRING;
        $attributeKeys = $this->otherAttributes->keySet_0()->toArray_0();
        $attributeSize = \JR::alen($attributeKeys);
        $result = $this->before;
        $result = (\JR::str($result) . \JR::s($this->STARTINPUT));
        $result = (\JR::str($result) . \JR::s($this->TYPE));
        $result = (\JR::str($result) . \JR::s($this->type));
        $result = (\JR::str($result) . "\" ");
        $result = (\JR::str($result) . \JR::s($this->NAME));
        $result = (\JR::str($result) . \JR::s($this->name));
        $result = (\JR::str($result) . "\" ");
        $i = 0;
        for (; ($i < $attributeSize); $i = \JR::i32($i + 1)) {
            $key = $attributeKeys->a[$i];
            $value = $this->otherAttributes->get_1($key);
            if ((($value !== null) && (\JS::compareTo_1($value, $stringUtil->EMPTY_STRING) != 0))) {
                $result = (\JR::str($result) . \JR::s($key));
                $result = (\JR::str($result) . "=\"");
                $result = (\JR::str($result) . \JR::s($value));
                $result = (\JR::str($result) . "\" ");
            }
        }
        $result = (\JR::str($result) . \JR::s($this->END));
        $result = (\JR::str($result) . \JR::s($this->ENDINPUT));
        $result = (\JR::str($result) . \JR::s($this->after));
        return $result;
    }
}

<<__DynamicallyCallable>>
function jclinit_HtmlInput(): void {
    \org\allbinary\logic\visual\dhtml\html\input\HtmlInput::jclinit();
}

