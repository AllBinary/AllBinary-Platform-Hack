// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai\scroller;

class RandomPatrolFlockingFiringAIFactory extends \java\lang\Object_ implements \org\allbinary\game\ai\ArtificialIntelligenceInterfaceFactoryInterface {
    public static bool $jci_RandomPatrolFlockingFiringAIFactory = false;

    public static function jclinit(): void {
        if (self::$jci_RandomPatrolFlockingFiringAIFactory) {
            return;
        }
        self::$jci_RandomPatrolFlockingFiringAIFactory = true;
    }

    public function initFields_RandomPatrolFlockingFiringAIFactory(): this {
        return $this;
    }

    public function jinit_RandomPatrolFlockingFiringAIFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_RandomPatrolFlockingFiringAIFactory();
        return $this;
    }
    public function getInstance_3(dynamic $hashtable, dynamic $ownerLayerInterface, dynamic $gameInput): dynamic {
        $artificialIntelligenceInterface = \JR::newArray(2, null);
        $artificialIntelligenceInterface->a[0] = (new \org\allbinary\game\ag\ai\scroller\RandomPatrolAI())->jinit_RandomPatrolAI_3($hashtable, $ownerLayerInterface, $gameInput);
        $artificialIntelligenceInterface->a[1] = (new \org\allbinary\game\ag\ai\scroller\TimedFireAI())->jinit_TimedFireAI_3(1800, $ownerLayerInterface, $gameInput);
        return (new \org\allbinary\game\ag\ai\ArrayAI())->jinit_ArrayAI_3($artificialIntelligenceInterface, $ownerLayerInterface, $gameInput);
    }
}

<<__DynamicallyCallable>>
function jclinit_RandomPatrolFlockingFiringAIFactory(): void {
    \org\allbinary\game\ag\ai\scroller\RandomPatrolFlockingFiringAIFactory::jclinit();
}

