// Generated Code Do Not Modify
namespace org\allbinary\game\input\mapping;

class MotionInputMappingEventListener extends \java\lang\Object_ implements \org\allbinary\game\input\mapping\event\InputMappingEventListenerInterface {
    public static bool $jci_MotionInputMappingEventListener = false;

    public static function jclinit(): void {
        if (self::$jci_MotionInputMappingEventListener) {
            return;
        }
        self::$jci_MotionInputMappingEventListener = true;
    }

    public function initFields_MotionInputMappingEventListener(): this {
        return $this;
    }

    public function jinit_MotionInputMappingEventListener_0(): this {
        $this->jinit_Object_0();
        $this->initFields_MotionInputMappingEventListener();
        return $this;
    }
    public function onEvent_1(dynamic $eventObject): void {
        \org\allbinary\logic\communication\log\ForcedLogUtil::log_2(\org\allbinary\logic\util\event\EventStrings::getInstance_0()->PERFORMANCE_MESSAGE, $this);
    }
    public function onInputMappingEvent_1(dynamic $inputMappingEvent): void {
        \org\allbinary\game\input\motion\action\GameKeyCompleteMotionGestureInputEventFactory::getInstance_0()->updateAll_0();
        \org\allbinary\input\motion\button\BasicTouchInputFactory::getInstance_0()->updateAll_1($inputMappingEvent->getInputToGameKeyMapping_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_MotionInputMappingEventListener(): void {
    \org\allbinary\game\input\mapping\MotionInputMappingEventListener::jclinit();
}

