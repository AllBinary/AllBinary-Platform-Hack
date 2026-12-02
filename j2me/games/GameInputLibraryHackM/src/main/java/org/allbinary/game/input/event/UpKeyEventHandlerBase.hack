// Generated Code Do Not Modify
namespace org\allbinary\game\input\event;

class UpKeyEventHandlerBase extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public dynamic $list = null;
    public static bool $jci_UpKeyEventHandlerBase = false;
    public static dynamic $TOTAL_LISTENERS = ' Total PlayerGameInput Listeners: ';
    public static dynamic $LISTENER_LABEL = ' PlayerGameInput Listener: ';

    public static function jclinit(): void {
        if (self::$jci_UpKeyEventHandlerBase) {
            return;
        }
        self::$jci_UpKeyEventHandlerBase = true;
    }

    public function initFields_UpKeyEventHandlerBase(): this {
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public function jinit_UpKeyEventHandlerBase_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_UpKeyEventHandlerBase();
        return $this;
    }
    public function addListener_1(dynamic $playerGameInput): void {
        if ((!$this->list->contains_1($playerGameInput))) {
            $this->list->add_1($playerGameInput);
        }
    }
    public function removeAllListeners_0(): void {
        $this->list->clear_0();
        parent::removeAllListeners_0();
    }
    public function removeListenerSingleThreaded_1(dynamic $eventListenerInterface): void {
        $this->list->remove_1($eventListenerInterface);
        parent::removeListenerSingleThreaded_1($eventListenerInterface);
    }
    public function removeListener_1(dynamic $eventListenerInterface): void {
        $this->list->remove_1($eventListenerInterface);
        parent::removeListener_1($eventListenerInterface);
    }
    public function fireEventForInteger_1(dynamic $eventObject): void {
        $index = $this->list->size_0();
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            try {
                $playerGameInput = $this->list->objectArray->a[$index];
                $playerGameInput->onUpKeyEvent_1($eventObject);
            } catch (\Throwable $jxN68234) {
                $jcN68234 = \JR::caught($jxN68234);
                if (($jcN68234 is \java\lang\Exception)) {
                    $e = $jcN68234;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, \org\allbinary\logic\util\event\EventStrings::getInstance_0()->FIRE_EVENT, $e);
                } else {
                    throw $jxN68234;
                }
            }
        }
        $index = 0;
        $eventListenerInterface = \JR::nul();
        while (($index < $this->eventListenerInterfaceList->size_0())) {
            try {
                $eventListenerInterface = $this->eventListenerInterfaceList->get_1($index);
                $this->processForInteger_2($eventObject, $eventListenerInterface);
            } catch (\Throwable $jxN68589) {
                $jcN68589 = \JR::caught($jxN68589);
                if (($jcN68589 is \java\lang\Exception)) {
                    $e = $jcN68589;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, \org\allbinary\logic\util\event\EventStrings::getInstance_0()->FIRE_EVENT, $e);
                } else {
                    throw $jxN68589;
                }
            }
            $index = \JR::i32($index + 1);
        }
    }
    public function processForInteger_2(dynamic $eventObject, dynamic $eventListenerInterface): void {
        $upKeyEventListenerInterface = $eventListenerInterface;
        $upKeyEventListenerInterface->onUpKeyEvent_1($eventObject);
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1(parent::toString_0());
        $stringBuffer->append_1(self::$TOTAL_LISTENERS);
        $stringBuffer->appendint_1($this->list->size_0());
        $index = 0;
        for (; ($index < $this->list->size_0()); $index = \JR::i32($index + 1)) {
            try {
                $eventListenerInterface = $this->list->get_1($index);
                $stringBuffer->append_1(self::$LISTENER_LABEL);
                $stringBuffer->append_1($eventListenerInterface->toString_0());
            } catch (\Throwable $jxN69346) {
                $jcN69346 = \JR::caught($jxN69346);
                if (($jcN69346 is \java\lang\Exception)) {
                    $e = $jcN69346;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->TOSTRING, $e);
                } else {
                    throw $jxN69346;
                }
            }
        }
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_UpKeyEventHandlerBase(): void {
    \org\allbinary\game\input\event\UpKeyEventHandlerBase::jclinit();
}

