// Generated Code Do Not Modify
namespace org\allbinary\android\input\motion;

class MotionEventProcessor extends \java\lang\Object_ {
    public static bool $jci_MotionEventProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_MotionEventProcessor) {
            return;
        }
        self::$jci_MotionEventProcessor = true;
    }

    public function initFields_MotionEventProcessor(): this {
        return $this;
    }
    public function jinit_MotionEventProcessor_0(): this {
        $this->jinit_Object_0();
        $this->initFields_MotionEventProcessor();
        return $this;
    }
    public function process_1(dynamic $motionEvent): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_MotionEventProcessor(): void {
    \org\allbinary\android\input\motion\MotionEventProcessor::jclinit();
}

