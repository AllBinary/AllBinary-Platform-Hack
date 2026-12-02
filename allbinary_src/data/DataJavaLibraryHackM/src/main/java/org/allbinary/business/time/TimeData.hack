// Generated Code Do Not Modify
namespace org\allbinary\business\time;

class TimeData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public dynamic $START = null;
    public dynamic $END = null;
    public static bool $jci_TimeData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TimeData) {
            return;
        }
        self::$jci_TimeData = true;
        self::$instance = (new \org\allbinary\business\time\TimeData())->jinit_TimeData_0();
    }

    public function initFields_TimeData(): this {
        $this->NAME = 'TIME_NAME';
        $this->START = 'TIME_START';
        $this->END = 'TIME_END';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_TimeData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TimeData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_TimeData(): void {
    \org\allbinary\business\time\TimeData::jclinit();
}

