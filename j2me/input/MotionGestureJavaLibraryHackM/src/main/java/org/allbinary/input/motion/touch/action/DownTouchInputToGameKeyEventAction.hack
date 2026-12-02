// Generated Code Do Not Modify
namespace org\allbinary\input\motion\touch\action;

class DownTouchInputToGameKeyEventAction extends \org\allbinary\game\input\motion\action\GameKeyCompleteMotionGestureInputEvent {
    public static bool $jci_DownTouchInputToGameKeyEventAction = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_DownTouchInputToGameKeyEventAction) {
            return;
        }
        self::$jci_DownTouchInputToGameKeyEventAction = true;
        self::$instance = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_DownTouchInputToGameKeyEventAction(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        if ((\JR::same(self::$instance, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$instance = (new \org\allbinary\input\motion\touch\action\DownTouchInputToGameKeyEventAction())->jinit_DownTouchInputToGameKeyEventAction_0();
        }
        return self::$instance;
    }
    public function jinit_DownTouchInputToGameKeyEventAction_0(): this {
        $this->jinit_GameKeyCompleteMotionGestureInputEvent_3('Down Action', \org\allbinary\input\motion\gesture\TouchMotionGestureFactory::getInstance_0()->DOWN, \org\allbinary\game\input\PlatformInputMappingFactory::getInstance_0()->getPersistentInputMappingInstance_0()->getInputMapping_0());
        $this->initFields_DownTouchInputToGameKeyEventAction();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_DownTouchInputToGameKeyEventAction(): void {
    \org\allbinary\input\motion\touch\action\DownTouchInputToGameKeyEventAction::jclinit();
}

