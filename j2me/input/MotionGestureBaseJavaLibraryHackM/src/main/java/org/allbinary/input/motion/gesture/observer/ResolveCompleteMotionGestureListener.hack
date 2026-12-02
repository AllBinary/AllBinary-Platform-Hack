// Generated Code Do Not Modify
namespace org\allbinary\input\motion\gesture\observer;

class ResolveCompleteMotionGestureListener extends \java\lang\Object_ implements \org\allbinary\input\motion\gesture\observer\CompleteMotionGestureListenerInterface {
    public dynamic $logUtil = null;
    public static bool $jci_ResolveCompleteMotionGestureListener = false;

    public static function jclinit(): void {
        if (self::$jci_ResolveCompleteMotionGestureListener) {
            return;
        }
        self::$jci_ResolveCompleteMotionGestureListener = true;
    }

    public function initFields_ResolveCompleteMotionGestureListener(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_ResolveCompleteMotionGestureListener_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ResolveCompleteMotionGestureListener();
        $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->logUtil->putF_3('MotionGesture to CompleteMotionGesture Reciever', $this, $commonStrings->CONSTRUCTOR);
        \org\allbinary\game\input\CompleteMotionGestureInputEventHandler::getInstance_0()->addListener_1((new \org\allbinary\game\input\motion\action\GameKeyFromMotionGestureEventListener())->jinit_GameKeyFromMotionGestureEventListener_0());
        return $this;
    }
    public function onMotionGestureCompleted_1(dynamic $list): void {
        $configuration = \org\allbinary\input\motion\gesture\configuration\MotionGestureConfigurationFactory::getInstance_0();
        $commandActionsList = $configuration->getAssociateCommandActionsList_0();
        $size = $commandActionsList->size_0();
        $index = \JR::i32($size - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $association = $commandActionsList->objectArray->a[$index];
            if (($association->isMotionGestureArrayEquals_1($list) == true)) {
                $completeMotionGestureInputEvent = $association->getCommandAction_0();
                \org\allbinary\game\input\CompleteMotionGestureInputEventHandler::getInstance_0()->fireEvent_1($completeMotionGestureInputEvent);
                break;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ResolveCompleteMotionGestureListener(): void {
    \org\allbinary\input\motion\gesture\observer\ResolveCompleteMotionGestureListener::jclinit();
}

