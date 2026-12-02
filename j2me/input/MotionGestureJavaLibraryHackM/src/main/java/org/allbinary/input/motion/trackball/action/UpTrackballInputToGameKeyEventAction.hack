// Generated Code Do Not Modify
namespace org\allbinary\input\motion\trackball\action;

class UpTrackballInputToGameKeyEventAction extends \org\allbinary\game\input\motion\action\GameKeyCompleteMotionGestureInputEvent {
    public static bool $jci_UpTrackballInputToGameKeyEventAction = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_UpTrackballInputToGameKeyEventAction) {
            return;
        }
        self::$jci_UpTrackballInputToGameKeyEventAction = true;
        self::$instance = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_UpTrackballInputToGameKeyEventAction(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        if ((\JR::same(self::$instance, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$instance = (new \org\allbinary\input\motion\trackball\action\UpTrackballInputToGameKeyEventAction())->jinit_UpTrackballInputToGameKeyEventAction_0();
        }
        return self::$instance;
    }
    public function jinit_UpTrackballInputToGameKeyEventAction_0(): this {
        $this->jinit_GameKeyCompleteMotionGestureInputEvent_3('Up Action', \org\allbinary\input\motion\gesture\TrackballMotionGestureFactory::getInstance_0()->UP, \org\allbinary\game\input\PlatformInputMappingFactory::getInstance_0()->getPersistentInputMappingInstance_0()->getInputMapping_0());
        $this->initFields_UpTrackballInputToGameKeyEventAction();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_UpTrackballInputToGameKeyEventAction(): void {
    \org\allbinary\input\motion\trackball\action\UpTrackballInputToGameKeyEventAction::jclinit();
}

