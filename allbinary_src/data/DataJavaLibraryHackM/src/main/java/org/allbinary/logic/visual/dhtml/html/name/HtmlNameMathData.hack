// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\dhtml\html\name;

class HtmlNameMathData extends \java\lang\Object_ {
    public dynamic $EQUALS = null;
    public dynamic $PLUS = null;
    public dynamic $MINUS = null;
    public dynamic $DIVIDE = null;
    public dynamic $MULTIPLY = null;
    public static bool $jci_HtmlNameMathData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_HtmlNameMathData) {
            return;
        }
        self::$jci_HtmlNameMathData = true;
        self::$instance = (new \org\allbinary\logic\visual\dhtml\html\name\HtmlNameMathData())->jinit_HtmlNameMathData_0();
    }

    public function initFields_HtmlNameMathData(): this {
        $this->EQUALS = '_EQUALS_';
        $this->PLUS = '_PLUS_';
        $this->MINUS = '_MINUS_';
        $this->DIVIDE = '_DIVIDE_';
        $this->MULTIPLY = '_MULTIPLY_';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_HtmlNameMathData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_HtmlNameMathData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_HtmlNameMathData(): void {
    \org\allbinary\logic\visual\dhtml\html\name\HtmlNameMathData::jclinit();
}

