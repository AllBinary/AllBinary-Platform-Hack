// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\dhtml\html\table;

class HtmlTableData extends \java\lang\Object_ {
    public dynamic $LEFT = null;
    public dynamic $RIGHT = null;
    public dynamic $NONE = null;
    public dynamic $TOP = null;
    public dynamic $BOTTOM = null;
    public dynamic $TOPBOT = null;
    public dynamic $SIDES = null;
    public dynamic $ALL = null;
    public dynamic $BORDERED = null;
    public dynamic $BASIC = null;
    public dynamic $ROWS = null;
    public dynamic $FRAMES = null;
    public static bool $jci_HtmlTableData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_HtmlTableData) {
            return;
        }
        self::$jci_HtmlTableData = true;
        self::$instance = (new \org\allbinary\logic\visual\dhtml\html\table\HtmlTableData())->jinit_HtmlTableData_0();
    }

    public function initFields_HtmlTableData(): this {
        $this->LEFT = \org\allbinary\string\CommonStrings::getInstance_0()->LEFT;
        $this->RIGHT = \org\allbinary\string\CommonStrings::getInstance_0()->RIGHT;
        $this->NONE = 'none';
        $this->TOP = 'top';
        $this->BOTTOM = 'bottom';
        $this->TOPBOT = 'topbot';
        $this->SIDES = 'sides';
        $this->ALL = 'all';
        $this->BORDERED = 'border';
        $this->BASIC = 'basic';
        $this->ROWS = 'rows';
        $this->FRAMES = \JR::arr(vec[$this->NONE, $this->TOP, $this->BOTTOM, $this->TOPBOT, $this->SIDES, $this->ALL, $this->BORDERED]);
        return $this;
    }

    public function jinit_HtmlTableData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_HtmlTableData();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_HtmlTableData(): void {
    \org\allbinary\logic\visual\dhtml\html\table\HtmlTableData::jclinit();
}

