// Generated Code Do Not Modify
namespace org\allbinary\game\input\event;

class DownKeyEventHandlerBase extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public dynamic $list = null;
    public static bool $jci_DownKeyEventHandlerBase = false;
    public static dynamic $TOTAL_LISTENERS = ' Total PlayerGameInput Listeners: ';
    public static dynamic $LISTENER_LABEL = ' PlayerGameInput Listener: ';

    public static function jclinit(): void {
        if (self::$jci_DownKeyEventHandlerBase) {
            return;
        }
        self::$jci_DownKeyEventHandlerBase = true;
    }

    public function initFields_DownKeyEventHandlerBase(): this {
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public function jinit_DownKeyEventHandlerBase_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_DownKeyEventHandlerBase();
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
    public function fireEventI_1(dynamic $eventObject): void {
        $index = $this->list->size_0();
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            try {
                $playerGameInput = $this->list->objectArray->a[$index];
                $playerGameInput->onDownKey_1($eventObject);
            } catch (\Throwable $jxN68410) {
                $jcN68410 = \JR::caught($jxN68410);
                if (($jcN68410 is \java\lang\Exception)) {
                    $e = $jcN68410;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, \org\allbinary\logic\util\event\EventStrings::getInstance_0()->FIRE_EVENT, $e);
                } else {
                    throw $jxN68410;
                }
            }
        }
        $index = 0;
        $eventListenerInterface = \JR::nul();
        while (($index < $this->eventListenerInterfaceList->size_0())) {
            try {
                $eventListenerInterface = $this->eventListenerInterfaceList->get_1($index);
                $this->processI_2($eventObject, $eventListenerInterface);
            } catch (\Throwable $jxN68769) {
                $jcN68769 = \JR::caught($jxN68769);
                if (($jcN68769 is \java\lang\Exception)) {
                    $e = $jcN68769;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, \org\allbinary\logic\util\event\EventStrings::getInstance_0()->FIRE_EVENT, $e);
                } else {
                    throw $jxN68769;
                }
            }
            $index = \JR::i32($index + 1);
        }
    }
    public function fireEventForGameKeyEvent_1(dynamic $eventObject): void {
        $size = $this->list->size_0();
        $index = $size;
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            try {
                $playerGameInput = $this->list->objectArray->a[$index];
                $playerGameInput->onDownKeyEvent_1($eventObject);
            } catch (\Throwable $jxN69161) {
                $jcN69161 = \JR::caught($jxN69161);
                if (($jcN69161 is \java\lang\Exception)) {
                    $e = $jcN69161;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, \org\allbinary\logic\util\event\EventStrings::getInstance_0()->FIRE_EVENT, $e);
                } else {
                    throw $jxN69161;
                }
            }
        }
        $index = 0;
        $eventListenerInterface = \JR::nul();
        while (($index < $this->eventListenerInterfaceList->size_0())) {
            try {
                $eventListenerInterface = $this->eventListenerInterfaceList->get_1($index);
                $this->processEvent_2($eventObject, $eventListenerInterface);
            } catch (\Throwable $jxN69505) {
                $jcN69505 = \JR::caught($jxN69505);
                if (($jcN69505 is \java\lang\Exception)) {
                    $e = $jcN69505;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, \org\allbinary\logic\util\event\EventStrings::getInstance_0()->FIRE_EVENT, $e);
                } else {
                    throw $jxN69505;
                }
            }
            $index = \JR::i32($index + 1);
        }
    }
    public function processI_2(dynamic $eventObject, dynamic $eventListenerInterface): void {
        $downKeyEventListenerInterface = $eventListenerInterface;
        $downKeyEventListenerInterface->onDownKey_1($eventObject);
    }
    public function processEvent_2(dynamic $eventObject, dynamic $eventListenerInterface): void {
        $downKeyEventListenerInterface = $eventListenerInterface;
        $downKeyEventListenerInterface->onDownKeyEvent_1($eventObject);
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1(parent::toString_0());
        $stringBuffer->append_1(self::$TOTAL_LISTENERS);
        $stringBuffer->appendint_1($this->list->size_0());
        $eventListenerInterface = \JR::nul();
        $index = 0;
        for (; ($index < $this->list->size_0()); $index = \JR::i32($index + 1)) {
            try {
                $eventListenerInterface = $this->list->get_1($index);
                $stringBuffer->append_1(self::$LISTENER_LABEL);
                $stringBuffer->append_1($eventListenerInterface->toString_0());
            } catch (\Throwable $jxN70462) {
                $jcN70462 = \JR::caught($jxN70462);
                if (($jcN70462 is \java\lang\Exception)) {
                    $e = $jcN70462;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->TOSTRING, $e);
                } else {
                    throw $jxN70462;
                }
            }
        }
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_DownKeyEventHandlerBase(): void {
    \org\allbinary\game\input\event\DownKeyEventHandlerBase::jclinit();
}

