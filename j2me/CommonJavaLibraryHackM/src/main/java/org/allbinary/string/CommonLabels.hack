// Generated Code Do Not Modify
namespace org\allbinary\string;

class CommonLabels extends \java\lang\Object_ {
    public dynamic $WIDTH_LABEL = null;
    public dynamic $HEIGHT_LABEL = null;
    public dynamic $END_LABEL = null;
    public dynamic $TOTAL_LABEL = null;
    public dynamic $INDEX_LABEL = null;
    public dynamic $START_LABEL = null;
    public dynamic $COMMAND_LABEL = null;
    public dynamic $NAME_LABEL = null;
    public dynamic $START = null;
    public dynamic $ELAPSED = null;
    public dynamic $CURRENT = null;
    public dynamic $NEXT = null;
    public dynamic $ITEM_LABEL = null;
    public dynamic $RESULT_ = null;
    public dynamic $COLON_SEP = null;
    public static bool $jci_CommonLabels = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_CommonLabels) {
            return;
        }
        self::$jci_CommonLabels = true;
        self::$instance = (new \org\allbinary\string\CommonLabels())->jinit_CommonLabels_0();
    }

    public function initFields_CommonLabels(): this {
        $this->WIDTH_LABEL = ' Width: ';
        $this->HEIGHT_LABEL = ' Height: ';
        $this->END_LABEL = 'End: ';
        $this->TOTAL_LABEL = 'Total: ';
        $this->INDEX_LABEL = 'index: ';
        $this->START_LABEL = 'Start: ';
        $this->COMMAND_LABEL = 'Command: ';
        $this->NAME_LABEL = 'Name: ';
        $this->START = $this->START_LABEL;
        $this->ELAPSED = ' Elapsed: ';
        $this->CURRENT = ' Current: ';
        $this->NEXT = 'Next';
        $this->ITEM_LABEL = 'Item: ';
        $this->RESULT_ = 'Result: ';
        $this->COLON_SEP = ': ';
        return $this;
    }

    public function jinit_CommonLabels_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CommonLabels();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_CommonLabels(): void {
    \org\allbinary\string\CommonLabels::jclinit();
}

