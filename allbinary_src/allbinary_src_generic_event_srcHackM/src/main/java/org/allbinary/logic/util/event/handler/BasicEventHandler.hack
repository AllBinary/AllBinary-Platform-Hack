// Generated Code Do Not Modify
namespace org\allbinary\logic\util\event\handler;

class BasicEventHandler extends \java\lang\Object_ implements \org\allbinary\logic\util\event\handler\BasicEventHandlerInterface {
    public dynamic $logUtil = null;
    public dynamic $eventListenerInterfaceList = null;
    public static bool $jci_BasicEventHandler = false;
    public static dynamic $PERFORMANCE_MESSAGE = 'Use Custom onEvent Methods for needed optimization';

    public static function jclinit(): void {
        if (self::$jci_BasicEventHandler) {
            return;
        }
        self::$jci_BasicEventHandler = true;
    }

    public function initFields_BasicEventHandler(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_BasicEventHandler_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasicEventHandler();
        $this->eventListenerInterfaceList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $LISTENER = ' Listener: ';
        $stringBuffer->append_1('Total Listeners: ');
        $stringBuffer->appendint_1($this->eventListenerInterfaceList->size_0());
        $eventListenerInterface = \JR::nul();
        $index = 0;
        while (($index < $this->eventListenerInterfaceList->size_0())) {
            try {
                $eventListenerInterface = $this->eventListenerInterfaceList->objectArray->a[$index];
                $stringBuffer->append_1($LISTENER);
                $stringBuffer->append_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->toString_1($eventListenerInterface));
            } catch (\Throwable $jxN68509) {
                $jcN68509 = \JR::caught($jxN68509);
                if (($jcN68509 is \java\lang\Exception)) {
                    $e = $jcN68509;
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->TOSTRING, $e);
                } else {
                    throw $jxN68509;
                }
            }
            $index = \JR::i32($index + 1);
        }
        return $stringBuffer->toString_0();
    }
    public function removeAllListeners_0(): void {
        $this->eventListenerInterfaceList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
    }
    public function addListenerSingleThreaded_1(dynamic $eventListenerInterface): void {
        if ((!$this->eventListenerInterfaceList->contains_1($eventListenerInterface))) {
            $this->eventListenerInterfaceList->add_1($eventListenerInterface);
        }
    }
    public function addListenerInterface_1(dynamic $eventListenerInterface): void {
        if ((!$this->eventListenerInterfaceList->contains_1($eventListenerInterface))) {
            $this->eventListenerInterfaceList->add_1($eventListenerInterface);
        }
    }
    public function removeListenerSingleThreaded_1(dynamic $eventListenerInterface): void {
        $this->eventListenerInterfaceList->remove_1($eventListenerInterface);
    }
    public function removeListener_1(dynamic $eventListenerInterface): void {
        $this->eventListenerInterfaceList->remove_1($eventListenerInterface);
    }
    public function fireEvent_1(dynamic $eventObject): void {
        $index = 0;
        $eventListenerInterface = \JR::nul();
        while (($index < $this->eventListenerInterfaceList->size_0())) {
            try {
                $eventListenerInterface = $this->eventListenerInterfaceList->objectArray->a[$index];
                $this->process_2($eventObject, $eventListenerInterface);
            } catch (\Throwable $jxN69494) {
                $jcN69494 = \JR::caught($jxN69494);
                if (($jcN69494 is \java\lang\Exception)) {
                    $e = $jcN69494;
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, \org\allbinary\logic\util\event\EventStrings::getInstance_0()->FIRE_EVENT, $e);
                } else {
                    throw $jxN69494;
                }
            }
            $index = \JR::i32($index + 1);
        }
    }
    public function process_2(dynamic $eventObject, dynamic $eventListenerInterface): void {
        $eventListenerInterface->onEvent_1($eventObject);
    }
    public function getEventListenerInterfaceListP_0(): dynamic {
        return $this->eventListenerInterfaceList;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicEventHandler(): void {
    \org\allbinary\logic\util\event\handler\BasicEventHandler::jclinit();
}

