// Generated Code Do Not Modify
namespace org\allbinary\game\input\event;

class UpGameKeyEventHandlerBase extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public dynamic $list = null;
    public static bool $jci_UpGameKeyEventHandlerBase = false;
    public static dynamic $TOTAL_LISTENERS = ' Total PlayerGameInput Listeners: ';
    public static dynamic $LISTENER_LABEL = ' PlayerGameInput Listener: ';

    public static function jclinit(): void {
        if (self::$jci_UpGameKeyEventHandlerBase) {
            return;
        }
        self::$jci_UpGameKeyEventHandlerBase = true;
    }

    public function initFields_UpGameKeyEventHandlerBase(): this {
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public function jinit_UpGameKeyEventHandlerBase_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_UpGameKeyEventHandlerBase();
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
                $playerGameInput->onUpGameKeyEvent_1($eventObject);
            } catch (\Throwable $jxN68280) {
                $jcN68280 = \JR::caught($jxN68280);
                if (($jcN68280 is \java\lang\Exception)) {
                    $e = $jcN68280;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, \org\allbinary\logic\util\event\EventStrings::getInstance_0()->FIRE_EVENT, $e);
                } else {
                    throw $jxN68280;
                }
            }
        }
        parent::fireEvent_1($eventObject);
    }
    public function process_2(dynamic $eventObject, dynamic $eventListenerInterface): void {
        $upGameKeyEventListenerInterface = $eventListenerInterface;
        $upGameKeyEventListenerInterface->onUpGameKeyEvent_1($eventObject);
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $size = $this->list->size_0();
        $stringBuffer->append_1(parent::toString_0());
        $stringBuffer->append_1(self::$TOTAL_LISTENERS);
        $stringBuffer->appendint_1($size);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            try {
                $eventListenerInterface = $this->list->get_1($index);
                $stringBuffer->append_1(self::$LISTENER_LABEL);
                $stringBuffer->append_1($eventListenerInterface->toString_0());
            } catch (\Throwable $jxN69173) {
                $jcN69173 = \JR::caught($jxN69173);
                if (($jcN69173 is \java\lang\Exception)) {
                    $e = $jcN69173;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->TOSTRING, $e);
                } else {
                    throw $jxN69173;
                }
            }
        }
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_UpGameKeyEventHandlerBase(): void {
    \org\allbinary\game\input\event\UpGameKeyEventHandlerBase::jclinit();
}

