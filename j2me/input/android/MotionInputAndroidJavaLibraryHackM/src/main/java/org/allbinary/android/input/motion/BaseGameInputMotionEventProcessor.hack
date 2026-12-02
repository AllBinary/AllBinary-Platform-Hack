// Generated Code Do Not Modify
namespace org\allbinary\android\input\motion;

class BaseGameInputMotionEventProcessor extends \org\allbinary\android\input\motion\MotionEventProcessor {
    public dynamic $commonStrings = null;
    public dynamic $gameMotionGestureListener = null;
    public static bool $jci_BaseGameInputMotionEventProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_BaseGameInputMotionEventProcessor) {
            return;
        }
        self::$jci_BaseGameInputMotionEventProcessor = true;
    }

    public function initFields_BaseGameInputMotionEventProcessor(): this {
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_BaseGameInputMotionEventProcessor_0(): this {
        $this->jinit_MotionEventProcessor_0();
        $this->initFields_BaseGameInputMotionEventProcessor();
        $this->gameMotionGestureListener = (new \org\allbinary\input\motion\gesture\observer\GameMotionGestureListener())->jinit_GameMotionGestureListener_1(\org\allbinary\input\motion\gesture\observer\MotionGestureReceiveInterfaceFactory::getInstance_0());
        $this->addListener_0();
        return $this;
    }
    public function process_1(dynamic $motionEvent): void {
    }
    public function addListener_0(): void {
        $motionGesturesHandler = \org\allbinary\input\motion\gesture\observer\BasicMotionGesturesHandler::getInstance_0();
        $motionGesturesHandler->addListenerInterface_1($this->gameMotionGestureListener);
    }
}

<<__DynamicallyCallable>>
function jclinit_BaseGameInputMotionEventProcessor(): void {
    \org\allbinary\android\input\motion\BaseGameInputMotionEventProcessor::jclinit();
}

