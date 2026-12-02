// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map;

class GeographicMapEventHandler extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public dynamic $list = null;
    public static bool $jci_GeographicMapEventHandler = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GeographicMapEventHandler) {
            return;
        }
        self::$jci_GeographicMapEventHandler = true;
        self::$instance = (new \org\allbinary\media\graphics\geography\map\GeographicMapEventHandler())->jinit_GeographicMapEventHandler_0();
    }

    public function initFields_GeographicMapEventHandler(): this {
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_GeographicMapEventHandler_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_GeographicMapEventHandler();
        return $this;
    }
    public function addListener_1(dynamic $gameLayer): void {
        if ((!$this->list->contains_1($gameLayer))) {
            $this->list->add_1($gameLayer);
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
    public function fireEvent_0(): void {
        $index = $this->list->size_0();
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            try {
                $gameLayer = $this->list->get_1($index);
                $gameLayer->move_0();
            } catch (\Throwable $jxN69977) {
                $jcN69977 = \JR::caught($jxN69977);
                if (($jcN69977 is \java\lang\Exception)) {
                    $e = $jcN69977;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, \org\allbinary\logic\util\event\EventStrings::getInstance_0()->FIRE_EVENT, $e);
                } else {
                    throw $jxN69977;
                }
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_GeographicMapEventHandler(): void {
    \org\allbinary\media\graphics\geography\map\GeographicMapEventHandler::jclinit();
}

