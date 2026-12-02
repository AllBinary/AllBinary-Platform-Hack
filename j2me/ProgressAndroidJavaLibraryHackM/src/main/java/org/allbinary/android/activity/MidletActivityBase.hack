// Generated Code Do Not Modify
namespace org\allbinary\android\activity;

class MidletActivityBase extends \android\app\Activity implements \org\allbinary\game\configuration\event\GameFeatureListenerInterface, \org\allbinary\game\configuration\event\GameInitializedListenerInterface, \org\allbinary\android\activity\SimpleProgressActivityInterface, \org\allbinary\android\activity\KeyInputViewCompositeInterface, \org\allbinary\android\GenericMotionEventVerifyInterface {
    public static bool $jci_MidletActivityBase = false;

    public static function jclinit(): void {
        if (self::$jci_MidletActivityBase) {
            return;
        }
        self::$jci_MidletActivityBase = true;
    }

    public function initFields_MidletActivityBase(): this {
        return $this;
    }

    public function jinit_MidletActivityBase_0(): this {
        $this->jinit_Activity_0();
        $this->initFields_MidletActivityBase();
        return $this;
    }
    public function onGameFeatureChange_1(dynamic $gameFeatureEvent): void {
    }
    public function onEvent_1(dynamic $eventObject): void {
    }
    public function onGameInitialized_1(dynamic $gameInitializedEvent): void {
    }
    public function onSetProgress_2(int $value, dynamic $text): void {
    }
    public function onDismissProgress_1(dynamic $animationSequence): void {
    }
    public function onShowProgress_2(bool $indeterminate, dynamic $animationSequence): void {
    }
    public function getRootView_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getView_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function setKeyInputView_1(dynamic $keyInputView): void {
    }
    public function onGenericMotionEvent_1(dynamic $event): bool {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_MidletActivityBase(): void {
    \org\allbinary\android\activity\MidletActivityBase::jclinit();
}

