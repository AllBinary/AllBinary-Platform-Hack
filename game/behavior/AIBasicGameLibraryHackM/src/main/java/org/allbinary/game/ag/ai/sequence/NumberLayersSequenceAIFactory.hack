// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai\sequence;

class NumberLayersSequenceAIFactory extends \java\lang\Object_ {
    public static bool $jci_NumberLayersSequenceAIFactory = false;

    public static function jclinit(): void {
        if (self::$jci_NumberLayersSequenceAIFactory) {
            return;
        }
        self::$jci_NumberLayersSequenceAIFactory = true;
    }

    public function initFields_NumberLayersSequenceAIFactory(): this {
        return $this;
    }

    public function jinit_NumberLayersSequenceAIFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NumberLayersSequenceAIFactory();
        return $this;
    }
    public function getInstance_4(int $numberOfEnemiesLeft, dynamic $artificialIntelligenceInterface, dynamic $ownerLayerInterface, dynamic $gameInput): dynamic {
        return (new \org\allbinary\game\ag\ai\sequence\NumberLayersSequenceAI())->jinit_NumberLayersSequenceAI_4($numberOfEnemiesLeft, $artificialIntelligenceInterface, $ownerLayerInterface, $gameInput);
    }
}

<<__DynamicallyCallable>>
function jclinit_NumberLayersSequenceAIFactory(): void {
    \org\allbinary\game\ag\ai\sequence\NumberLayersSequenceAIFactory::jclinit();
}

