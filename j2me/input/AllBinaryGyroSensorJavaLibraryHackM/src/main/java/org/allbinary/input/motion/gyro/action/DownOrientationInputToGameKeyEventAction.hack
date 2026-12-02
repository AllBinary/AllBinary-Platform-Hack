// Generated Code Do Not Modify
namespace org\allbinary\input\motion\gyro\action;

class DownOrientationInputToGameKeyEventAction extends \org\allbinary\game\input\motion\action\GameKeyCompleteMotionGestureInputEvent {
    public static bool $jci_DownOrientationInputToGameKeyEventAction = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_DownOrientationInputToGameKeyEventAction) {
            return;
        }
        self::$jci_DownOrientationInputToGameKeyEventAction = true;
        self::$instance = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_DownOrientationInputToGameKeyEventAction(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        if ((\JR::same(self::$instance, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$instance = (new \org\allbinary\input\motion\gyro\action\DownOrientationInputToGameKeyEventAction())->jinit_DownOrientationInputToGameKeyEventAction_0();
        }
        return self::$instance;
    }
    public function jinit_DownOrientationInputToGameKeyEventAction_0(): this {
        $this->jinit_GameKeyCompleteMotionGestureInputEvent_3('Down Action', \org\allbinary\input\gyro\OrientationMotionGestureFactory::getInstance_0()->DOWN, \org\allbinary\game\input\PlatformInputMappingFactory::getInstance_0()->getPersistentInputMappingInstance_0()->getInputMapping_0());
        $this->initFields_DownOrientationInputToGameKeyEventAction();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_DownOrientationInputToGameKeyEventAction(): void {
    \org\allbinary\input\motion\gyro\action\DownOrientationInputToGameKeyEventAction::jclinit();
}

