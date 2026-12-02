// Generated Code Do Not Modify
namespace org\allbinary\game\layer\waypoint\event;

class WaypointEventHandlerFactory extends \java\lang\Object_ {
    public static bool $jci_WaypointEventHandlerFactory = false;
    public static dynamic $eventHandlerArray = null;

    public static function jclinit(): void {
        if (self::$jci_WaypointEventHandlerFactory) {
            return;
        }
        self::$jci_WaypointEventHandlerFactory = true;
        self::$eventHandlerArray = \JR::arr(vec[(new \org\allbinary\game\layer\waypoint\event\WaypointEventHandler())->jinit_WaypointEventHandler_0(), (new \org\allbinary\game\layer\waypoint\event\WaypointEventHandler())->jinit_WaypointEventHandler_0(), (new \org\allbinary\game\layer\waypoint\event\WaypointEventHandler())->jinit_WaypointEventHandler_0(), (new \org\allbinary\game\layer\waypoint\event\WaypointEventHandler())->jinit_WaypointEventHandler_0(), (new \org\allbinary\game\layer\waypoint\event\WaypointEventHandler())->jinit_WaypointEventHandler_0(), (new \org\allbinary\game\layer\waypoint\event\WaypointEventHandler())->jinit_WaypointEventHandler_0(), (new \org\allbinary\game\layer\waypoint\event\WaypointEventHandler())->jinit_WaypointEventHandler_0(), (new \org\allbinary\game\layer\waypoint\event\WaypointEventHandler())->jinit_WaypointEventHandler_0(), (new \org\allbinary\game\layer\waypoint\event\WaypointEventHandler())->jinit_WaypointEventHandler_0(), (new \org\allbinary\game\layer\waypoint\event\WaypointEventHandler())->jinit_WaypointEventHandler_0()]);
    }

    public function initFields_WaypointEventHandlerFactory(): this {
        return $this;
    }

    public function jinit_WaypointEventHandlerFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_WaypointEventHandlerFactory();
        return $this;
    }
    public static function getInstance_1(dynamic $groupInterface): dynamic {
        $groupId = $groupInterface->getGroupId_0();
        return self::$eventHandlerArray->a[$groupId];
    }
    public static function removeAll_0(): void {
        $index = \JR::i32(\JR::alen(self::$eventHandlerArray) - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            self::$eventHandlerArray->a[$index]->removeAllListeners_0();
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_WaypointEventHandlerFactory(): void {
    \org\allbinary\game\layer\waypoint\event\WaypointEventHandlerFactory::jclinit();
}

