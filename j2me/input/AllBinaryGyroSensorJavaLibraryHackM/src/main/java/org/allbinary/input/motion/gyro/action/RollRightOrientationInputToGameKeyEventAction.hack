// Generated Code Do Not Modify
namespace org\allbinary\input\motion\gyro\action;

class RollRightOrientationInputToGameKeyEventAction extends \org\allbinary\game\input\motion\action\GameKeyCompleteMotionGestureInputEvent {
    public static bool $jci_RollRightOrientationInputToGameKeyEventAction = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_RollRightOrientationInputToGameKeyEventAction) {
            return;
        }
        self::$jci_RollRightOrientationInputToGameKeyEventAction = true;
        self::$instance = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_RollRightOrientationInputToGameKeyEventAction(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        if ((\JR::same(self::$instance, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$instance = (new \org\allbinary\input\motion\gyro\action\RollRightOrientationInputToGameKeyEventAction())->jinit_RollRightOrientationInputToGameKeyEventAction_0();
        }
        return self::$instance;
    }
    public function jinit_RollRightOrientationInputToGameKeyEventAction_0(): this {
        $this->jinit_GameKeyCompleteMotionGestureInputEvent_3('Roll Right Action', \org\allbinary\input\gyro\OrientationMotionGestureFactory::getInstance_0()->ROLL_RIGHT, \org\allbinary\game\input\PlatformInputMappingFactory::getInstance_0()->getPersistentInputMappingInstance_0()->getInputMapping_0());
        $this->initFields_RollRightOrientationInputToGameKeyEventAction();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_RollRightOrientationInputToGameKeyEventAction(): void {
    \org\allbinary\input\motion\gyro\action\RollRightOrientationInputToGameKeyEventAction::jclinit();
}

