// Generated Code Do Not Modify
namespace org\allbinary\input\motion\gyro\action;

class RollLeftOrientationInputToGameKeyEventAction extends \org\allbinary\game\input\motion\action\GameKeyCompleteMotionGestureInputEvent {
    public static bool $jci_RollLeftOrientationInputToGameKeyEventAction = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_RollLeftOrientationInputToGameKeyEventAction) {
            return;
        }
        self::$jci_RollLeftOrientationInputToGameKeyEventAction = true;
        self::$instance = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_RollLeftOrientationInputToGameKeyEventAction(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        if ((\JR::same(self::$instance, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$instance = (new \org\allbinary\input\motion\gyro\action\RollLeftOrientationInputToGameKeyEventAction())->jinit_RollLeftOrientationInputToGameKeyEventAction_0();
        }
        return self::$instance;
    }
    public function jinit_RollLeftOrientationInputToGameKeyEventAction_0(): this {
        $this->jinit_GameKeyCompleteMotionGestureInputEvent_3('Roll Left Action', \org\allbinary\input\gyro\OrientationMotionGestureFactory::getInstance_0()->ROLL_LEFT, \org\allbinary\game\input\PlatformInputMappingFactory::getInstance_0()->getPersistentInputMappingInstance_0()->getInputMapping_0());
        $this->initFields_RollLeftOrientationInputToGameKeyEventAction();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_RollLeftOrientationInputToGameKeyEventAction(): void {
    \org\allbinary\input\motion\gyro\action\RollLeftOrientationInputToGameKeyEventAction::jclinit();
}

