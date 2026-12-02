// Generated Code Do Not Modify
namespace org\allbinary\input\motion\touch\action;

class DiagonalDownRightTouchInputToGameKeyEventAction extends \org\allbinary\game\input\motion\action\GameKeyCompleteMotionGestureInputEvent {
    public static bool $jci_DiagonalDownRightTouchInputToGameKeyEventAction = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_DiagonalDownRightTouchInputToGameKeyEventAction) {
            return;
        }
        self::$jci_DiagonalDownRightTouchInputToGameKeyEventAction = true;
        self::$instance = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_DiagonalDownRightTouchInputToGameKeyEventAction(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        if ((\JR::same(self::$instance, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$instance = (new \org\allbinary\input\motion\touch\action\DiagonalDownRightTouchInputToGameKeyEventAction())->jinit_DiagonalDownRightTouchInputToGameKeyEventAction_0();
        }
        return self::$instance;
    }
    public function jinit_DiagonalDownRightTouchInputToGameKeyEventAction_0(): this {
        $this->jinit_GameKeyCompleteMotionGestureInputEvent_3('Diagonal Down Right Action', \org\allbinary\input\motion\gesture\TouchMotionGestureFactory::getInstance_0()->DIAGONAL_DOWN_RIGHT, \org\allbinary\game\input\PlatformInputMappingFactory::getInstance_0()->getPersistentInputMappingInstance_0()->getInputMapping_0());
        $this->initFields_DiagonalDownRightTouchInputToGameKeyEventAction();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_DiagonalDownRightTouchInputToGameKeyEventAction(): void {
    \org\allbinary\input\motion\touch\action\DiagonalDownRightTouchInputToGameKeyEventAction::jclinit();
}

