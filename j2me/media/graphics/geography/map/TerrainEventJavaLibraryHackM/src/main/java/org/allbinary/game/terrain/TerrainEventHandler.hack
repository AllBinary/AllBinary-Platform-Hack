// Generated Code Do Not Modify
namespace org\allbinary\game\terrain;

class TerrainEventHandler extends \org\allbinary\logic\util\event\handler\BasicEventHandler {
    public dynamic $list = null;
    public static bool $jci_TerrainEventHandler = false;
    public static dynamic $hashtable = null;

    public static function jclinit(): void {
        if (self::$jci_TerrainEventHandler) {
            return;
        }
        self::$jci_TerrainEventHandler = true;
        self::$hashtable = \org\allbinary\logic\StdUtil::getInstance_0()->NULL_TABLE;
    }

    public function initFields_TerrainEventHandler(): this {
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public static function init_0(): void {
        self::$hashtable = \org\allbinary\logic\StdUtil::getInstance_0()->createHashtable_0();
    }
    public static function getInstance_1(dynamic $anyType): dynamic {
        $eventHandlerCanBeNull = self::$hashtable->get_1($anyType);
        if (($eventHandlerCanBeNull === null)) {
            $eventHandlerCanBeNull = (new \org\allbinary\game\terrain\TerrainEventHandler())->jinit_TerrainEventHandler_0();
            self::$hashtable->put_2($anyType, $eventHandlerCanBeNull);
        }
        return $eventHandlerCanBeNull;
    }
    public function jinit_TerrainEventHandler_0(): this {
        $this->jinit_BasicEventHandler_0();
        $this->initFields_TerrainEventHandler();
        return $this;
    }
    public function addListener_1(dynamic $terrainEventListener): void {
        if ((!$this->list->contains_1($terrainEventListener))) {
            $this->list->add_1($terrainEventListener);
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
                $terrainEventListener = $this->list->get_1($index);
                $terrainEventListener->onTerrainEvent_1($eventObject);
            } catch (\Throwable $jxN69437) {
                $jcN69437 = \JR::caught($jxN69437);
                if (($jcN69437 is \java\lang\Exception)) {
                    $e = $jcN69437;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, \org\allbinary\logic\util\event\EventStrings::getInstance_0()->FIRE_EVENT, $e);
                } else {
                    throw $jxN69437;
                }
            }
        }
        parent::fireEvent_1($eventObject);
    }
    public function process_2(dynamic $eventObject, dynamic $eventListenerInterface): void {
        $terrainEventListenerInterface = $eventListenerInterface;
        $terrainEventListenerInterface->onTerrainEvent_1($eventObject);
    }
}

<<__DynamicallyCallable>>
function jclinit_TerrainEventHandler(): void {
    \org\allbinary\game\terrain\TerrainEventHandler::jclinit();
}

