// Generated Code Do Not Modify
namespace org\allbinary\string;

class CommonStateStrings extends \java\lang\Object_ {
    public dynamic $CONTEXT = null;
    public dynamic $FINISH = null;
    public dynamic $CREATE = null;
    public dynamic $START = null;
    public dynamic $RESTART = null;
    public dynamic $RESUME = null;
    public dynamic $PAUSE = null;
    public dynamic $STOP = null;
    public dynamic $DESTROY = null;
    public dynamic $BIND = null;
    public dynamic $ON_SAVE_INSTANCE_STATE = null;
    public dynamic $ON_START_COMMAND = null;
    public static bool $jci_CommonStateStrings = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_CommonStateStrings) {
            return;
        }
        self::$jci_CommonStateStrings = true;
        self::$instance = (new \org\allbinary\string\CommonStateStrings())->jinit_CommonStateStrings_0();
    }

    public function initFields_CommonStateStrings(): this {
        $this->CONTEXT = 'Context: ';
        $this->FINISH = 'finish';
        $this->CREATE = 'onCreate';
        $this->START = 'onStart';
        $this->RESTART = 'onRestart';
        $this->RESUME = 'onResume';
        $this->PAUSE = 'onPause';
        $this->STOP = 'onStop';
        $this->DESTROY = 'onDestroy';
        $this->BIND = 'onBind';
        $this->ON_SAVE_INSTANCE_STATE = 'onSaveInstanceState';
        $this->ON_START_COMMAND = 'onStartCommand';
        return $this;
    }

    public function jinit_CommonStateStrings_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CommonStateStrings();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_CommonStateStrings(): void {
    \org\allbinary\string\CommonStateStrings::jclinit();
}

