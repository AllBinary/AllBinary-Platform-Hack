// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\dhtml\html\table;

class HtmlTable extends \org\allbinary\logic\visual\dhtml\html\HtmlTag {
    public dynamic $END = null;
    public dynamic $START = null;
    public dynamic $ENDTAG = null;
    public dynamic $CLASS = null;
    public dynamic $DIRECTION = null;
    public dynamic $ID = null;
    public dynamic $LANG = null;
    public dynamic $UNITS = null;
    public dynamic $BORDER = null;
    public dynamic $CELLPADDING = null;
    public dynamic $CELLSPACING = null;
    public dynamic $COLS = null;
    public dynamic $FLOAT = null;
    public dynamic $FRAME = null;
    public dynamic $RULES = null;
    public dynamic $STYLE = null;
    public dynamic $BORDERCOLLAPSE = null;
    public int $numberOfColumns = 0;
    public dynamic $before = null;
    public dynamic $border = null;
    public dynamic $cellpadding = null;
    public dynamic $cellspacing = null;
    public dynamic $style = null;
    public dynamic $name = null;
    public dynamic $after = null;
    public dynamic $htmlRowsVector = null;
    public static bool $jci_HtmlTable = false;

    public static function jclinit(): void {
        if (self::$jci_HtmlTable) {
            return;
        }
        self::$jci_HtmlTable = true;
    }

    public function initFields_HtmlTable(): this {
        $this->END = '>';
        $this->START = '<table ';
        $this->ENDTAG = '</table>';
        $this->CLASS = 'class';
        $this->DIRECTION = 'dir';
        $this->ID = 'id';
        $this->LANG = 'lang';
        $this->UNITS = 'units';
        $this->BORDER = 'border';
        $this->CELLPADDING = 'cellpadding';
        $this->CELLSPACING = 'cellspacing';
        $this->COLS = 'cols';
        $this->FLOAT = 'float';
        $this->FRAME = 'frame';
        $this->RULES = 'rules';
        $this->STYLE = 'style';
        $this->BORDERCOLLAPSE = 'border-collapse: collapse';
        $this->numberOfColumns = 0;
        return $this;
    }
    public function jinit_HtmlTable_4(dynamic $before, dynamic $cellpadding, dynamic $cellspacing, dynamic $after): this {
        $this->jinit_HtmlTag_0();
        $this->initFields_HtmlTable();
        $this->before = $before;
        $this->cellpadding = $cellpadding;
        $this->cellspacing = $cellspacing;
        $this->after = $after;
        $this->htmlRowsVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->addAttribute_2($this->BORDER, \org\allbinary\string\CommonPhoneStrings::getInstance_0()->ZERO);
        $this->addAttribute_2($this->CELLPADDING, $this->cellpadding);
        $this->addAttribute_2($this->CELLSPACING, $this->cellspacing);
        $this->addAttribute_2($this->STYLE, $this->BORDERCOLLAPSE);
        return $this;
    }
    public function addRow_1(dynamic $htmlRow): void {
        if (($this->numberOfColumns < $htmlRow->getNumberOfColumns_0())) {
            $this->numberOfColumns = $htmlRow->getNumberOfColumns_0();
        }
        $this->htmlRowsVector->add_1($htmlRow);
    }
    public function toString_0(): dynamic {
        $stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        $result = $stringUtil->EMPTY_STRING;
        $attributeKeys = $this->otherAttributes->keySet_0()->toArray_0();
        $result = $this->before;
        $result = (\JR::str($result) . \JR::s($this->START));
        $result = (\JR::str($result) . ' ');
        $i = 0;
        for (; ($i < \JR::alen($attributeKeys)); $i = \JR::i32($i + 1)) {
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
        $size = $this->htmlRowsVector->size_0();
        $i = 0;
        for (; ($i < $size); $i = \JR::i32($i + 1)) {
            $result = (\JR::str($result) . \JR::s(\JV::toString_0($this->htmlRowsVector->get_1($i))));
            $result = (\JR::str($result) . ' ');
        }
        $result = (\JR::str($result) . \JR::s($this->ENDTAG));
        $result = (\JR::str($result) . \JR::s($this->after));
        return $result;
    }
}

<<__DynamicallyCallable>>
function jclinit_HtmlTable(): void {
    \org\allbinary\logic\visual\dhtml\html\table\HtmlTable::jclinit();
}

