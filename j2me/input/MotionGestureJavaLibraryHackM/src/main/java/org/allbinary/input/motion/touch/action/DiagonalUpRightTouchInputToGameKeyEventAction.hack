// Generated Code Do Not Modify
namespace org\allbinary\input\motion\touch\action;

class DiagonalUpRightTouchInputToGameKeyEventAction extends \org\allbinary\game\input\motion\action\GameKeyCompleteMotionGestureInputEvent {
    public static bool $jci_DiagonalUpRightTouchInputToGameKeyEventAction = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_DiagonalUpRightTouchInputToGameKeyEventAction) {
            return;
        }
        self::$jci_DiagonalUpRightTouchInputToGameKeyEventAction = true;
        self::$instance = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_DiagonalUpRightTouchInputToGameKeyEventAction(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        if ((\JR::same(self::$instance, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$instance = (new \org\allbinary\input\motion\touch\action\DiagonalUpRightTouchInputToGameKeyEventAction())->jinit_DiagonalUpRightTouchInputToGameKeyEventAction_0();
        }
        return self::$instance;
    }
    public function jinit_DiagonalUpRightTouchInputToGameKeyEventAction_0(): this {
        $this->jinit_GameKeyCompleteMotionGestureInputEvent_3('Diagonal Up Right Action', \org\allbinary\input\motion\gesture\TouchMotionGestureFactory::getInstance_0()->DIAGONAL_UP_RIGHT, \org\allbinary\game\input\PlatformInputMappingFactory::getInstance_0()->getPersistentInputMappingInstance_0()->getInputMapping_0());
        $this->initFields_DiagonalUpRightTouchInputToGameKeyEventAction();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_DiagonalUpRightTouchInputToGameKeyEventAction(): void {
    \org\allbinary\input\motion\touch\action\DiagonalUpRightTouchInputToGameKeyEventAction::jclinit();
}

