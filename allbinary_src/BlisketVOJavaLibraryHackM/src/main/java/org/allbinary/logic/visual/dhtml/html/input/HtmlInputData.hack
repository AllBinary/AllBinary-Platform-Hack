// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\dhtml\html\input;

class HtmlInputData extends \java\lang\Object_ {
    public dynamic $TEXT = null;
    public dynamic $RADIO = null;
    public dynamic $CHECKBOX = null;
    public dynamic $HIDDEN = null;
    public dynamic $IMAGE = null;
    public dynamic $PASSWORD = null;
    public dynamic $RESET = null;
    public dynamic $SUBMIT = null;
    public dynamic $TYPES = null;
    public static bool $jci_HtmlInputData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_HtmlInputData) {
            return;
        }
        self::$jci_HtmlInputData = true;
        self::$instance = (new \org\allbinary\logic\visual\dhtml\html\input\HtmlInputData())->jinit_HtmlInputData_0();
    }

    public function initFields_HtmlInputData(): this {
        $this->TEXT = 'text';
        $this->RADIO = 'radio';
        $this->CHECKBOX = 'checkbox';
        $this->HIDDEN = 'hidden';
        $this->IMAGE = 'image';
        $this->PASSWORD = 'password';
        $this->RESET = 'reset';
        $this->SUBMIT = 'submit';
        $this->TYPES = \JR::arr(vec[$this->TEXT, $this->RADIO, $this->CHECKBOX, $this->HIDDEN, $this->IMAGE, $this->PASSWORD, $this->RADIO, $this->RESET, $this->SUBMIT]);
        return $this;
    }

    public function jinit_HtmlInputData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_HtmlInputData();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_HtmlInputData(): void {
    \org\allbinary\logic\visual\dhtml\html\input\HtmlInputData::jclinit();
}

