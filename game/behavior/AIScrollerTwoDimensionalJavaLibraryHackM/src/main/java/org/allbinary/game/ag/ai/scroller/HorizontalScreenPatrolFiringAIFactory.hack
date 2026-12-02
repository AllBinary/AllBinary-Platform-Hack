// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai\scroller;

class HorizontalScreenPatrolFiringAIFactory extends \java\lang\Object_ implements \org\allbinary\game\ai\ArtificialIntelligenceInterfaceFactoryInterface {
    public static bool $jci_HorizontalScreenPatrolFiringAIFactory = false;

    public static function jclinit(): void {
        if (self::$jci_HorizontalScreenPatrolFiringAIFactory) {
            return;
        }
        self::$jci_HorizontalScreenPatrolFiringAIFactory = true;
    }

    public function initFields_HorizontalScreenPatrolFiringAIFactory(): this {
        return $this;
    }

    public function jinit_HorizontalScreenPatrolFiringAIFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_HorizontalScreenPatrolFiringAIFactory();
        return $this;
    }
    public function getInstance_3(dynamic $hashtable, dynamic $ownerLayerInterface, dynamic $gameInput): dynamic {
        return (new \org\allbinary\game\ag\ai\scroller\HorizontalScreenPatrolAI())->jinit_HorizontalScreenPatrolAI_3($hashtable, $ownerLayerInterface, $gameInput);
    }
}

<<__DynamicallyCallable>>
function jclinit_HorizontalScreenPatrolFiringAIFactory(): void {
    \org\allbinary\game\ag\ai\scroller\HorizontalScreenPatrolFiringAIFactory::jclinit();
}

