// Generated Code Do Not Modify
namespace org\allbinary\android\input\motion;

class NoMotionEventProcessor extends \org\allbinary\android\input\motion\MotionEventProcessor {
    public static bool $jci_NoMotionEventProcessor = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_NoMotionEventProcessor) {
            return;
        }
        self::$jci_NoMotionEventProcessor = true;
        self::$SINGLETON = (new \org\allbinary\android\input\motion\MotionEventProcessor())->jinit_MotionEventProcessor_0();
    }

    public function initFields_NoMotionEventProcessor(): this {
        return $this;
    }

    public function jinit_NoMotionEventProcessor_0(): this {
        $this->jinit_MotionEventProcessor_0();
        $this->initFields_NoMotionEventProcessor();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
}

<<__DynamicallyCallable>>
function jclinit_NoMotionEventProcessor(): void {
    \org\allbinary\android\input\motion\NoMotionEventProcessor::jclinit();
}

