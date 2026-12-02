// Generated Code Do Not Modify
namespace org\allbinary\game\combat\destroy\event;

class DestroyedEventHandler extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public dynamic $list = null;
    public static bool $jci_DestroyedEventHandler = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_DestroyedEventHandler) {
            return;
        }
        self::$jci_DestroyedEventHandler = true;
        self::$instance = (new \org\allbinary\game\combat\destroy\event\DestroyedEventHandler())->jinit_DestroyedEventHandler_0();
    }

    public function initFields_DestroyedEventHandler(): this {
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_DestroyedEventHandler_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_DestroyedEventHandler();
        return $this;
    }
    public function addListener_1(dynamic $collidableDestroyableDamageableLayer): void {
        if ((!$this->list->contains_1($collidableDestroyableDamageableLayer))) {
            $this->list->add_1($collidableDestroyableDamageableLayer);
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
                $collidableDestroyableDamageableLayer = $this->list->objectArray->a[$index];
                $collidableDestroyableDamageableLayer->onDestroyed_1($eventObject);
            } catch (\Throwable $jxN74346) {
                $jcN74346 = \JR::caught($jxN74346);
                if (($jcN74346 is \java\lang\Exception)) {
                    $e = $jcN74346;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, \org\allbinary\logic\util\event\EventStrings::getInstance_0()->FIRE_EVENT, $e);
                } else {
                    throw $jxN74346;
                }
            }
        }
        parent::fireEvent_1($eventObject);
    }
    public function process_2(dynamic $eventObject, dynamic $eventListenerInterface): void {
        $destroyedEventListenerInterface = $eventListenerInterface;
        $destroyedEventListenerInterface->onDestroyed_1($eventObject);
    }
}

<<__DynamicallyCallable>>
function jclinit_DestroyedEventHandler(): void {
    \org\allbinary\game\combat\destroy\event\DestroyedEventHandler::jclinit();
}

