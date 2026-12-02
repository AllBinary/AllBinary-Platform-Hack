// Generated Code Do Not Modify
namespace org\allbinary\input\motion\trackball\action;

class DownTrackballInputToGameKeyEventAction extends \org\allbinary\game\input\motion\action\GameKeyCompleteMotionGestureInputEvent {
    public static bool $jci_DownTrackballInputToGameKeyEventAction = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_DownTrackballInputToGameKeyEventAction) {
            return;
        }
        self::$jci_DownTrackballInputToGameKeyEventAction = true;
        self::$instance = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_DownTrackballInputToGameKeyEventAction(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        if ((\JR::same(self::$instance, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$instance = (new \org\allbinary\input\motion\trackball\action\DownTrackballInputToGameKeyEventAction())->jinit_DownTrackballInputToGameKeyEventAction_0();
        }
        return self::$instance;
    }
    public function jinit_DownTrackballInputToGameKeyEventAction_0(): this {
        $this->jinit_GameKeyCompleteMotionGestureInputEvent_3('Down Action', \org\allbinary\input\motion\gesture\TrackballMotionGestureFactory::getInstance_0()->DOWN, \org\allbinary\game\input\PlatformInputMappingFactory::getInstance_0()->getPersistentInputMappingInstance_0()->getInputMapping_0());
        $this->initFields_DownTrackballInputToGameKeyEventAction();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_DownTrackballInputToGameKeyEventAction(): void {
    \org\allbinary\input\motion\trackball\action\DownTrackballInputToGameKeyEventAction::jclinit();
}

