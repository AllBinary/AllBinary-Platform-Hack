// Generated Code Do Not Modify
namespace org\allbinary\game\terrain;

class TerrainEventListener extends \java\lang\Object_ implements \org\allbinary\game\terrain\TerrainEventListenerInterface {
    public dynamic $list = null;
    public static bool $jci_TerrainEventListener = false;

    public static function jclinit(): void {
        if (self::$jci_TerrainEventListener) {
            return;
        }
        self::$jci_TerrainEventListener = true;
    }

    public function initFields_TerrainEventListener(): this {
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }

    public function jinit_TerrainEventListener_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TerrainEventListener();
        return $this;
    }
    public function onEvent_1(dynamic $eventObject): void {
        \org\allbinary\logic\communication\log\ForcedLogUtil::log_2(\org\allbinary\logic\util\event\EventStrings::getInstance_0()->PERFORMANCE_MESSAGE, $this);
    }
    public function onTerrainEvent_1(dynamic $terrainEvent): void {
        $this->list->clear_0();
        $this->list->add_1($terrainEvent);
    }
    public function getList_0(): dynamic {
        return $this->list;
    }
}

<<__DynamicallyCallable>>
function jclinit_TerrainEventListener(): void {
    \org\allbinary\game\terrain\TerrainEventListener::jclinit();
}

