// Generated Code Do Not Modify
namespace org\allbinary\game\input\event;

class DownGameKeyEventHandlerBase extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public dynamic $list = null;
    public static bool $jci_DownGameKeyEventHandlerBase = false;
    public static dynamic $TOTAL_LISTENERS = ' Total PlayerGameInput Listeners: ';
    public static dynamic $LISTENER_LABEL = ' PlayerGameInput Listener: ';

    public static function jclinit(): void {
        if (self::$jci_DownGameKeyEventHandlerBase) {
            return;
        }
        self::$jci_DownGameKeyEventHandlerBase = true;
    }

    public function initFields_DownGameKeyEventHandlerBase(): this {
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public function jinit_DownGameKeyEventHandlerBase_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_DownGameKeyEventHandlerBase();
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
    public function fireEvent_1(dynamic $eventObject): void {
        $index = $this->list->size_0();
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            try {
                $playerGameInput = $this->list->objectArray->a[$index];
                $playerGameInput->onDownGameKeyEvent_1($eventObject);
            } catch (\Throwable $jxN68270) {
                $jcN68270 = \JR::caught($jxN68270);
                if (($jcN68270 is \java\lang\Exception)) {
                    $e = $jcN68270;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, \org\allbinary\logic\util\event\EventStrings::getInstance_0()->FIRE_EVENT, $e);
                } else {
                    throw $jxN68270;
                }
            }
        }
        parent::fireEvent_1($eventObject);
    }
    public function process_2(dynamic $eventObject, dynamic $eventListenerInterface): void {
        $downGameKeyEventListenerInterface = $eventListenerInterface;
        $downGameKeyEventListenerInterface->onDownGameKeyEvent_1($eventObject);
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1(parent::toString_0());
        $stringBuffer->append_1(self::$TOTAL_LISTENERS);
        $stringBuffer->appendint_1($this->list->size_0());
        $eventListenerInterface = \JR::nul();
        $size = $this->list->size_0();
        $index = 0;
        while (($index < $size)) {
            try {
                $eventListenerInterface = $this->list->get_1($index);
                $stringBuffer->append_1(self::$LISTENER_LABEL);
                $stringBuffer->append_1($eventListenerInterface->toString_0());
            } catch (\Throwable $jxN69211) {
                $jcN69211 = \JR::caught($jxN69211);
                if (($jcN69211 is \java\lang\Exception)) {
                    $e = $jcN69211;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->TOSTRING, $e);
                } else {
                    throw $jxN69211;
                }
            }
            $index = \JR::i32($index + 1);
        }
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_DownGameKeyEventHandlerBase(): void {
    \org\allbinary\game\input\event\DownGameKeyEventHandlerBase::jclinit();
}

