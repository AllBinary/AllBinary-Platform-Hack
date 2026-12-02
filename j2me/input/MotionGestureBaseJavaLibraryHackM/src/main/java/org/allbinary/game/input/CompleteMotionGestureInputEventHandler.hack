// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class CompleteMotionGestureInputEventHandler extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public dynamic $list = null;
    public static bool $jci_CompleteMotionGestureInputEventHandler = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_CompleteMotionGestureInputEventHandler) {
            return;
        }
        self::$jci_CompleteMotionGestureInputEventHandler = true;
        self::$SINGLETON = (new \org\allbinary\game\input\CompleteMotionGestureInputEventHandler())->jinit_CompleteMotionGestureInputEventHandler_0();
    }

    public function initFields_CompleteMotionGestureInputEventHandler(): this {
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function jinit_CompleteMotionGestureInputEventHandler_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_CompleteMotionGestureInputEventHandler();
        return $this;
    }
    public function addListener_1(dynamic $completeMotionGestureInputEventListener): void {
        if ((!$this->list->contains_1($completeMotionGestureInputEventListener))) {
            $this->list->add_1($completeMotionGestureInputEventListener);
        }
    }
    public function removeAllListeners_0(): void {
        $this->list->clear_0();
        parent::removeAllListeners_0();
    }
    public function removeListener_1(dynamic $eventListenerInterface): void {
        $this->list->remove_1($eventListenerInterface);
        parent::removeListener_1($eventListenerInterface);
    }
    public function fireEvent_1(dynamic $eventObject): void {
        $index = $this->list->size_0();
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            try {
                $completeMotionGestureInputEventListener = $this->list->objectArray->a[$index];
                $completeMotionGestureInputEventListener->onCompleteMotionGestureInputEvent_1($eventObject);
            } catch (\Throwable $jxN67817) {
                $jcN67817 = \JR::caught($jxN67817);
                if (($jcN67817 is \java\lang\Exception)) {
                    $e = $jcN67817;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, \org\allbinary\logic\util\event\EventStrings::getInstance_0()->FIRE_EVENT, $e);
                } else {
                    throw $jxN67817;
                }
            }
        }
        parent::fireEvent_1($eventObject);
    }
    public function process_2(dynamic $eventObject, dynamic $eventListenerInterface): void {
        $completeMotionGestureInputEventListenerInterface = $eventListenerInterface;
        $completeMotionGestureInputEventListenerInterface->onCompleteMotionGestureInputEvent_1($eventObject);
    }
}

<<__DynamicallyCallable>>
function jclinit_CompleteMotionGestureInputEventHandler(): void {
    \org\allbinary\game\input\CompleteMotionGestureInputEventHandler::jclinit();
}

