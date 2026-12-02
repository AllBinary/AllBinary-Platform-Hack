// Generated Code Do Not Modify
namespace org\allbinary\input\motion\trackball\action;

class RightTrackballInputToGameKeyEventAction extends \org\allbinary\game\input\motion\action\GameKeyCompleteMotionGestureInputEvent {
    public static bool $jci_RightTrackballInputToGameKeyEventAction = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_RightTrackballInputToGameKeyEventAction) {
            return;
        }
        self::$jci_RightTrackballInputToGameKeyEventAction = true;
        self::$instance = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_RightTrackballInputToGameKeyEventAction(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        if ((\JR::same(self::$instance, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$instance = (new \org\allbinary\input\motion\trackball\action\RightTrackballInputToGameKeyEventAction())->jinit_RightTrackballInputToGameKeyEventAction_0();
        }
        return self::$instance;
    }
    public function jinit_RightTrackballInputToGameKeyEventAction_0(): this {
        $this->jinit_GameKeyCompleteMotionGestureInputEvent_3('Right Action', \org\allbinary\input\motion\gesture\TrackballMotionGestureFactory::getInstance_0()->RIGHT, \org\allbinary\game\input\PlatformInputMappingFactory::getInstance_0()->getPersistentInputMappingInstance_0()->getInputMapping_0());
        $this->initFields_RightTrackballInputToGameKeyEventAction();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_RightTrackballInputToGameKeyEventAction(): void {
    \org\allbinary\input\motion\trackball\action\RightTrackballInputToGameKeyEventAction::jclinit();
}

