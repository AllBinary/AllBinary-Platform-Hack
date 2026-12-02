// Generated Code Do Not Modify
namespace org\allbinary\input\motion\gyro\action;

class RightOrientationInputToGameKeyEventAction extends \org\allbinary\game\input\motion\action\GameKeyCompleteMotionGestureInputEvent {
    public static bool $jci_RightOrientationInputToGameKeyEventAction = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_RightOrientationInputToGameKeyEventAction) {
            return;
        }
        self::$jci_RightOrientationInputToGameKeyEventAction = true;
        self::$instance = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_RightOrientationInputToGameKeyEventAction(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        if ((\JR::same(self::$instance, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$instance = (new \org\allbinary\input\motion\gyro\action\RightOrientationInputToGameKeyEventAction())->jinit_RightOrientationInputToGameKeyEventAction_0();
        }
        return self::$instance;
    }
    public function jinit_RightOrientationInputToGameKeyEventAction_0(): this {
        $this->jinit_GameKeyCompleteMotionGestureInputEvent_3('Right Action', \org\allbinary\input\gyro\OrientationMotionGestureFactory::getInstance_0()->RIGHT, \org\allbinary\game\input\PlatformInputMappingFactory::getInstance_0()->getPersistentInputMappingInstance_0()->getInputMapping_0());
        $this->initFields_RightOrientationInputToGameKeyEventAction();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_RightOrientationInputToGameKeyEventAction(): void {
    \org\allbinary\input\motion\gyro\action\RightOrientationInputToGameKeyEventAction::jclinit();
}

