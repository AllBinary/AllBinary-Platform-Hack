// Generated Code Do Not Modify
namespace org\allbinary\input\motion\touch\action;

class RightTouchInputToGameKeyEventAction extends \org\allbinary\game\input\motion\action\GameKeyCompleteMotionGestureInputEvent {
    public static bool $jci_RightTouchInputToGameKeyEventAction = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_RightTouchInputToGameKeyEventAction) {
            return;
        }
        self::$jci_RightTouchInputToGameKeyEventAction = true;
        self::$instance = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_RightTouchInputToGameKeyEventAction(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        if ((\JR::same(self::$instance, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$instance = (new \org\allbinary\input\motion\touch\action\RightTouchInputToGameKeyEventAction())->jinit_RightTouchInputToGameKeyEventAction_0();
        }
        return self::$instance;
    }
    public function jinit_RightTouchInputToGameKeyEventAction_0(): this {
        $this->jinit_GameKeyCompleteMotionGestureInputEvent_3('Right Action', \org\allbinary\input\motion\gesture\TouchMotionGestureFactory::getInstance_0()->RIGHT, \org\allbinary\game\input\PlatformInputMappingFactory::getInstance_0()->getPersistentInputMappingInstance_0()->getInputMapping_0());
        $this->initFields_RightTouchInputToGameKeyEventAction();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_RightTouchInputToGameKeyEventAction(): void {
    \org\allbinary\input\motion\touch\action\RightTouchInputToGameKeyEventAction::jclinit();
}

