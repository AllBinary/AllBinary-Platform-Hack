// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai\scroller;

class TerrainPatrolAIFactory extends \java\lang\Object_ implements \org\allbinary\game\ai\ArtificialIntelligenceInterfaceFactoryInterface {
    public static bool $jci_TerrainPatrolAIFactory = false;

    public static function jclinit(): void {
        if (self::$jci_TerrainPatrolAIFactory) {
            return;
        }
        self::$jci_TerrainPatrolAIFactory = true;
    }

    public function initFields_TerrainPatrolAIFactory(): this {
        return $this;
    }

    public function jinit_TerrainPatrolAIFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TerrainPatrolAIFactory();
        return $this;
    }
    public function getInstance_3(dynamic $hashtable, dynamic $ownerLayerInterface, dynamic $gameInput): dynamic {
        $hashtable->put_2(\org\allbinary\game\ag\ai\scroller\BasePatrolAI::$MAX_DISTANCE, \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->getAt_1(220));
        return (new \org\allbinary\game\ag\ai\scroller\TerrainPatrolAI())->jinit_TerrainPatrolAI_3($hashtable, $ownerLayerInterface, $gameInput);
    }
}

<<__DynamicallyCallable>>
function jclinit_TerrainPatrolAIFactory(): void {
    \org\allbinary\game\ag\ai\scroller\TerrainPatrolAIFactory::jclinit();
}

