// Generated Code Do Not Modify
namespace org\allbinary\game\input\event;

class RawKeyEventHandler extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $eventListenerInterfaceList = null;
    public static bool $jci_RawKeyEventHandler = false;
    public static dynamic $instance = null;
    public static dynamic $TOTAL_LISTENERS = 'Total Listeners: ';
    public static dynamic $LISTENER_LABEL = ' Listener: ';

    public static function jclinit(): void {
        if (self::$jci_RawKeyEventHandler) {
            return;
        }
        self::$jci_RawKeyEventHandler = true;
        self::$instance = (new \org\allbinary\game\input\event\RawKeyEventHandler())->jinit_RawKeyEventHandler_0();
    }

    public function initFields_RawKeyEventHandler(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_RawKeyEventHandler_0(): this {
        $this->jinit_Object_0();
        $this->initFields_RawKeyEventHandler();
        $this->eventListenerInterfaceList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public function removeAllListeners_0(): void {
        $this->eventListenerInterfaceList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
    }
    public function addListeners_1(dynamic $vector): void {
        $eventListenerInterface = \JR::nul();
        $size = $vector->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $eventListenerInterface = $vector->get_1($index);
            $this->addListener_1($eventListenerInterface);
        }
    }
    public function addListenerSingleThreaded_1(dynamic $eventListenerInterface): void {
        if ((!$this->eventListenerInterfaceList->contains_1($eventListenerInterface))) {
            $this->eventListenerInterfaceList->add_1($eventListenerInterface);
        }
    }
    public function addListener_1(dynamic $eventListenerInterface): void {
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
    public function fireEvent_3(int $keyCode, int $deviceId, bool $repeated): void {
        $eventListenerInterface = \JR::nul();
        $index = 0;
        while (($index < $this->eventListenerInterfaceList->size_0())) {
            try {
                $eventListenerInterface = $this->eventListenerInterfaceList->get_1($index);
                $this->process_4($keyCode, $deviceId, $repeated, $eventListenerInterface);
            } catch (\Throwable $jxN68952) {
                $jcN68952 = \JR::caught($jxN68952);
                if (($jcN68952 is \java\lang\Exception)) {
                    $e = $jcN68952;
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, \org\allbinary\logic\util\event\EventStrings::getInstance_0()->FIRE_EVENT, $e);
                } else {
                    throw $jxN68952;
                }
            }
            $index = \JR::i32($index + 1);
        }
    }
    public function process_4(int $keyCode, int $deviceId, bool $repeated, dynamic $eventListenerInterface): void {
        $eventListenerInterface->onEventRaw_3($keyCode, $deviceId, $repeated);
    }
    public function getEventListenerInterfaceListP_0(): dynamic {
        return $this->eventListenerInterfaceList;
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1(self::$TOTAL_LISTENERS);
        $stringBuffer->appendint_1($this->eventListenerInterfaceList->size_0());
        $eventListenerInterface = \JR::nul();
        $index = 0;
        while (($index < $this->eventListenerInterfaceList->size_0())) {
            try {
                $eventListenerInterface = $this->eventListenerInterfaceList->get_1($index);
                $stringBuffer->append_1(self::$LISTENER_LABEL);
                $stringBuffer->append_1($eventListenerInterface->toString_0());
            } catch (\Throwable $jxN69872) {
                $jcN69872 = \JR::caught($jxN69872);
                if (($jcN69872 is \java\lang\Exception)) {
                    $e = $jcN69872;
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->TOSTRING, $e);
                } else {
                    throw $jxN69872;
                }
            }
            $index = \JR::i32($index + 1);
        }
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_RawKeyEventHandler(): void {
    \org\allbinary\game\input\event\RawKeyEventHandler::jclinit();
}

