// Generated Code Do Not Modify
namespace org\allbinary\string;

class CommonStrings extends \java\lang\Object_ {
    public dynamic $EMPTY = null;
    public dynamic $CREATE_IMAGE = null;
    public dynamic $PLEASE_WAIT = null;
    public dynamic $PLEASE_WAIT_FOR_SERVER = null;
    public dynamic $PERIODS = null;
    public dynamic $LOADING = null;
    public dynamic $CONSTRUCTOR = null;
    public dynamic $START = null;
    public dynamic $END = null;
    public dynamic $EXCEPTION = null;
    public dynamic $EXCEPTION_LABEL = null;
    public dynamic $CLEANUP = null;
    public dynamic $INIT = null;
    public dynamic $CLOSE = null;
    public dynamic $UP = null;
    public dynamic $DOWN = null;
    public dynamic $LEFT = null;
    public dynamic $RIGHT = null;
    public dynamic $DIRECTION_NAME = null;
    public dynamic $CREATE = null;
    public dynamic $REMOVE = null;
    public dynamic $UPDATE = null;
    public dynamic $DELETE = null;
    public dynamic $delete = null;
    public dynamic $LOAD = null;
    public dynamic $SAVE = null;
    public dynamic $ADD = null;
    public dynamic $DROP = null;
    public dynamic $INSERT = null;
    public dynamic $VISIT = null;
    public dynamic $START_METHOD_NAME = null;
    public dynamic $END_METHOD_NAME = null;
    public dynamic $GET = null;
    public dynamic $PROCESS = null;
    public dynamic $GET_INSTANCE = null;
    public dynamic $GET_LIST = null;
    public dynamic $RUN = null;
    public dynamic $START_RUNNABLE = null;
    public dynamic $RUNNING = null;
    public dynamic $END_RUNNABLE = null;
    public dynamic $DISABLE = null;
    public dynamic $ENABLE = null;
    public dynamic $SUCCESS = null;
    public dynamic $FAILURE = null;
    public dynamic $NOT_IMPLEMENTED = null;
    public dynamic $UNKNOWN = null;
    public dynamic $ON_EVENT = null;
    public dynamic $IS_VALID = null;
    public dynamic $TOSTRING = null;
    public dynamic $ADD_LISTENER = null;
    public dynamic $REMOVE_LISTENER = null;
    public dynamic $SIZE = null;
    public static bool $jci_CommonStrings = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_CommonStrings) {
            return;
        }
        self::$jci_CommonStrings = true;
        self::$instance = (new \org\allbinary\string\CommonStrings())->jinit_CommonStrings_0();
    }

    public function initFields_CommonStrings(): this {
        $this->EMPTY = 'Empty';
        $this->CREATE_IMAGE = 'createImage';
        $this->PLEASE_WAIT = 'Please Wait';
        $this->PLEASE_WAIT_FOR_SERVER = 'Please Wait Getting Data From Server...';
        $this->PERIODS = '...';
        $this->LOADING = 'Loading...';
        $this->CONSTRUCTOR = 'Constructor';
        $this->START = 'Start';
        $this->END = 'End';
        $this->EXCEPTION = 'Exception';
        $this->EXCEPTION_LABEL = 'Exception: ';
        $this->CLEANUP = 'cleanup';
        $this->INIT = 'init';
        $this->CLOSE = 'close';
        $this->UP = 'up';
        $this->DOWN = 'down';
        $this->LEFT = 'left';
        $this->RIGHT = 'right';
        $this->DIRECTION_NAME = \JR::arr(vec[$this->DOWN, $this->LEFT, $this->RIGHT, $this->UP]);
        $this->CREATE = 'Create';
        $this->REMOVE = 'Remove';
        $this->UPDATE = 'Update';
        $this->DELETE = 'Delete';
        $this->delete = 'delete';
        $this->LOAD = 'load';
        $this->SAVE = 'save';
        $this->ADD = 'Add';
        $this->DROP = 'Drop';
        $this->INSERT = 'Insert';
        $this->VISIT = 'visit';
        $this->START_METHOD_NAME = $this->START;
        $this->END_METHOD_NAME = 'end';
        $this->GET = 'get';
        $this->PROCESS = 'process';
        $this->GET_INSTANCE = 'getInstance';
        $this->GET_LIST = 'getList';
        $this->RUN = 'run';
        $this->START_RUNNABLE = 'Start Runnable';
        $this->RUNNING = 'Running';
        $this->END_RUNNABLE = 'End Runnable';
        $this->DISABLE = 'disable';
        $this->ENABLE = 'enable';
        $this->SUCCESS = 'Command Success';
        $this->FAILURE = 'Command Failed';
        $this->NOT_IMPLEMENTED = 'Not Implemented';
        $this->UNKNOWN = 'Unknown';
        $this->ON_EVENT = 'onEvent';
        $this->IS_VALID = 'isValid';
        $this->TOSTRING = 'toString';
        $this->ADD_LISTENER = 'addListener';
        $this->REMOVE_LISTENER = 'removeListener';
        $this->SIZE = 'size';
        return $this;
    }

    public function jinit_CommonStrings_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CommonStrings();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_CommonStrings(): void {
    \org\allbinary\string\CommonStrings::jclinit();
}

