// Generated Code Do Not Modify
namespace org\allbinary\android\input\motion\event;

class AnalogControllerConfigurationEventHandler extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public dynamic $list = null;
    public static bool $jci_AnalogControllerConfigurationEventHandler = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_AnalogControllerConfigurationEventHandler) {
            return;
        }
        self::$jci_AnalogControllerConfigurationEventHandler = true;
        self::$instance = (new \org\allbinary\android\input\motion\event\AnalogControllerConfigurationEventHandler())->jinit_AnalogControllerConfigurationEventHandler_0();
    }

    public function initFields_AnalogControllerConfigurationEventHandler(): this {
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_AnalogControllerConfigurationEventHandler_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_AnalogControllerConfigurationEventHandler();
        return $this;
    }
    public function addListener_1(dynamic $analogControllerConfigurationEventListenerInterface): void {
        if ((!$this->list->contains_1($analogControllerConfigurationEventListenerInterface))) {
            $this->list->add_1($analogControllerConfigurationEventListenerInterface);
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
                $playerGameInput = $this->list->objectArray->a[$index];
                $playerGameInput->onAnalogControllerConfigurationEvent_1($eventObject);
            } catch (\Throwable $jxN67684) {
                $jcN67684 = \JR::caught($jxN67684);
                if (($jcN67684 is \java\lang\Exception)) {
                    $e = $jcN67684;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, \org\allbinary\logic\util\event\EventStrings::getInstance_0()->FIRE_EVENT, $e);
                } else {
                    throw $jxN67684;
                }
            }
        }
        parent::fireEvent_1($eventObject);
    }
    public function process_2(dynamic $eventObject, dynamic $eventListenerInterface): void {
        $analogControllerConfigurationEventListenerInterface = ($eventListenerInterface);
        $analogControllerConfigurationEventListenerInterface->onAnalogControllerConfigurationEvent_1($eventObject);
    }
}

<<__DynamicallyCallable>>
function jclinit_AnalogControllerConfigurationEventHandler(): void {
    \org\allbinary\android\input\motion\event\AnalogControllerConfigurationEventHandler::jclinit();
}

