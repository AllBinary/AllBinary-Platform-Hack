// Generated Code Do Not Modify
namespace org\allbinary\logic\util\event;

class EventStrings extends \java\lang\Object_ {
    public dynamic $PERFORMANCE_MESSAGE = null;
    public dynamic $TOTAL_LISTENERS = null;
    public dynamic $LISTENER_LABEL = null;
    public dynamic $FIRE_EVENT = null;
    public static bool $jci_EventStrings = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_EventStrings) {
            return;
        }
        self::$jci_EventStrings = true;
        self::$instance = (new \org\allbinary\logic\util\event\EventStrings())->jinit_EventStrings_0();
    }

    public function initFields_EventStrings(): this {
        $this->PERFORMANCE_MESSAGE = 'Use Custom onEvent Methods for needed optimization';
        $this->TOTAL_LISTENERS = 'Total Listeners: ';
        $this->LISTENER_LABEL = ' Listener: ';
        $this->FIRE_EVENT = 'fireEvent';
        return $this;
    }

    public function jinit_EventStrings_0(): this {
        $this->jinit_Object_0();
        $this->initFields_EventStrings();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_EventStrings(): void {
    \org\allbinary\logic\util\event\EventStrings::jclinit();
}

