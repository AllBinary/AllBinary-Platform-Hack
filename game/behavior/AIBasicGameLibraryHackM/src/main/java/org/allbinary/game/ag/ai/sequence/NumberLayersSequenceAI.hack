// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai\sequence;

class NumberLayersSequenceAI extends \org\allbinary\game\ag\ai\sequence\SequenceAI {
    public int $numberOfLayersLeft = 0;
    public static bool $jci_NumberLayersSequenceAI = false;

    public static function jclinit(): void {
        if (self::$jci_NumberLayersSequenceAI) {
            return;
        }
        self::$jci_NumberLayersSequenceAI = true;
    }

    public function initFields_NumberLayersSequenceAI(): this {
        return $this;
    }
    public function jinit_NumberLayersSequenceAI_4(int $numberOfEnemiesLeft, dynamic $artificialIntelligenceInterface, dynamic $ownerLayerInterface, dynamic $gameInput): this {
        $this->jinit_SequenceAI_3($artificialIntelligenceInterface, $ownerLayerInterface, $gameInput);
        $this->initFields_NumberLayersSequenceAI();
        $this->numberOfLayersLeft = $numberOfEnemiesLeft;
        return $this;
    }
    public function processAI_1(dynamic $allBinaryLayerManager): void {
        if (($this->getIndex_0() == 0)) {
            if (($allBinaryLayerManager->getSize_0() < $this->numberOfLayersLeft)) {
                $this->setIndex_1(1);
            }
        }
        parent::processAI_1($allBinaryLayerManager);
    }
}

<<__DynamicallyCallable>>
function jclinit_NumberLayersSequenceAI(): void {
    \org\allbinary\game\ag\ai\sequence\NumberLayersSequenceAI::jclinit();
}

