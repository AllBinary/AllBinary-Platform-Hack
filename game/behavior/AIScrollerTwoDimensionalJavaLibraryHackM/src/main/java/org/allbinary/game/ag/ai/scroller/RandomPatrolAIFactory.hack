// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai\scroller;

class RandomPatrolAIFactory extends \java\lang\Object_ implements \org\allbinary\game\ai\ArtificialIntelligenceInterfaceFactoryInterface {
    public static bool $jci_RandomPatrolAIFactory = false;

    public static function jclinit(): void {
        if (self::$jci_RandomPatrolAIFactory) {
            return;
        }
        self::$jci_RandomPatrolAIFactory = true;
    }

    public function initFields_RandomPatrolAIFactory(): this {
        return $this;
    }

    public function jinit_RandomPatrolAIFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_RandomPatrolAIFactory();
        return $this;
    }
    public function getInstance_3(dynamic $hashtable, dynamic $ownerLayerInterface, dynamic $gameInput): dynamic {
        return (new \org\allbinary\game\ag\ai\scroller\RandomPatrolAI())->jinit_RandomPatrolAI_3($hashtable, $ownerLayerInterface, $gameInput);
    }
}

<<__DynamicallyCallable>>
function jclinit_RandomPatrolAIFactory(): void {
    \org\allbinary\game\ag\ai\scroller\RandomPatrolAIFactory::jclinit();
}

