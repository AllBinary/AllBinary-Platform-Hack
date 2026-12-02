// Generated Code Do Not Modify
namespace org\allbinary\thread;

class ThreadPoolStrings extends \java\lang\Object_ {
    public dynamic $ADD_TASK = null;
    public dynamic $START_TASK = null;
    public dynamic $COMPLETE_TASK = null;
    public static bool $jci_ThreadPoolStrings = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ThreadPoolStrings) {
            return;
        }
        self::$jci_ThreadPoolStrings = true;
        self::$instance = (new \org\allbinary\thread\ThreadPoolStrings())->jinit_ThreadPoolStrings_0();
    }

    public function initFields_ThreadPoolStrings(): this {
        $this->ADD_TASK = 'addTask';
        $this->START_TASK = 'Started Task: ';
        $this->COMPLETE_TASK = 'Completed Task: ';
        return $this;
    }

    public function jinit_ThreadPoolStrings_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ThreadPoolStrings();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_ThreadPoolStrings(): void {
    \org\allbinary\thread\ThreadPoolStrings::jclinit();
}

