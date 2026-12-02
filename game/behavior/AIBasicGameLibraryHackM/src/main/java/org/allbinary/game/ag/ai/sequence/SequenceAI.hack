// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai\sequence;

class SequenceAI extends \org\allbinary\game\ag\ai\ArrayAI {
    public int $index = 0;
    public static bool $jci_SequenceAI = false;
    public static dynamic $SEQUENCE_AI = 'Sequence AI';

    public static function jclinit(): void {
        if (self::$jci_SequenceAI) {
            return;
        }
        self::$jci_SequenceAI = true;
    }

    public function initFields_SequenceAI(): this {
        return $this;
    }
    public function jinit_SequenceAI_3(dynamic $artificialIntelligenceInterfaceArray, dynamic $ownerLayerInterface, dynamic $gameInput): this {
        $this->jinit_ArrayAI_3($artificialIntelligenceInterfaceArray, $ownerLayerInterface, $gameInput);
        $this->initFields_SequenceAI();
        return $this;
    }
    public function processAI_1(dynamic $allBinaryLayerManager): void {
        $this->getArtificialIntelligenceInterface_0()->a[$this->index]->processAI_1($allBinaryLayerManager);
    }
    public function next_0(): void {
        $this->index = \JR::i32($this->index + 1);
        $artificialIntelligenceInterface = $this->getSelectedArtificialIntelligenceInterface_0();
        if (($artificialIntelligenceInterface->getId_0() == \org\allbinary\ai\ArtificialIntelligence::$AI_ID)) {
            $artificialIntelligenceTransitionInterface = $artificialIntelligenceInterface;
            $artificialIntelligenceTransitionInterface->transition_0();
        }
    }
    public function getIndex_0(): int {
        return $this->index;
    }
    public function setIndex_1(int $index): void {
        $this->index = $index;
    }
    public function getSelectedArtificialIntelligenceInterface_0(): dynamic {
        return $this->getArtificialIntelligenceInterface_0()->a[$this->index];
    }
    public function getName_0(): dynamic {
        return self::$SEQUENCE_AI;
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1(parent::toString_0());
        $stringBuffer->append_1(' Selected AI: ');
        $stringBuffer->append_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->toString_1($this->getSelectedArtificialIntelligenceInterface_0()));
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_SequenceAI(): void {
    \org\allbinary\game\ag\ai\sequence\SequenceAI::jclinit();
}

