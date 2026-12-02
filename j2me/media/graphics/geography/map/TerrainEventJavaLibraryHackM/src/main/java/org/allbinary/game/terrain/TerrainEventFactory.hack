// Generated Code Do Not Modify
namespace org\allbinary\game\terrain;

class TerrainEventFactory extends \java\lang\Object_ implements \org\allbinary\logic\util\event\AllBinaryEventObjectFactoryInterface {
    public static bool $jci_TerrainEventFactory = false;

    public static function jclinit(): void {
        if (self::$jci_TerrainEventFactory) {
            return;
        }
        self::$jci_TerrainEventFactory = true;
    }

    public function initFields_TerrainEventFactory(): this {
        return $this;
    }
    public function jinit_TerrainEventFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TerrainEventFactory();
        return $this;
    }
    public function getInstance_0(): dynamic {
        return (new \org\allbinary\game\terrain\TerrainEvent())->jinit_TerrainEvent_1(\org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT);
    }
}

<<__DynamicallyCallable>>
function jclinit_TerrainEventFactory(): void {
    \org\allbinary\game\terrain\TerrainEventFactory::jclinit();
}

