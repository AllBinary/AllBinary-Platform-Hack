// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai;

class NumberOnOwnGroupSequenceAI extends \org\allbinary\game\ag\ai\sequence\SequenceAI {
    public dynamic $numberOnSameTeam = null;
    public static bool $jci_NumberOnOwnGroupSequenceAI = false;

    public static function jclinit(): void {
        if (self::$jci_NumberOnOwnGroupSequenceAI) {
            return;
        }
        self::$jci_NumberOnOwnGroupSequenceAI = true;
    }

    public function initFields_NumberOnOwnGroupSequenceAI(): this {
        return $this;
    }
    public function jinit_NumberOnOwnGroupSequenceAI_4(dynamic $numberOnSameTeam, dynamic $artificialIntelligenceInterface, dynamic $ownerLayerInterface, dynamic $gameInput): this {
        $this->jinit_SequenceAI_3($artificialIntelligenceInterface, $ownerLayerInterface, $gameInput);
        $this->initFields_NumberOnOwnGroupSequenceAI();
        $this->numberOnSameTeam = $numberOnSameTeam;
        return $this;
    }
    public function processAI_1(dynamic $allBinaryLayerManager): void {
        $layerInterface = $this->getOwnerLayerInterface_0();
        $index = $this->getIndex_0();
        if ((\JR::alen($this->numberOnSameTeam) > $index)) {
            $size = \org\allbinary\game\layer\identification\GroupLayerManagerListener::getInstance_0()->getGroupSizeFromInterface_1($layerInterface);
            if ((\JV::intValue_0($this->numberOnSameTeam->a[$index]) > $size)) {
                $this->next_0();
            }
        }
        parent::processAI_1($allBinaryLayerManager);
    }
}

<<__DynamicallyCallable>>
function jclinit_NumberOnOwnGroupSequenceAI(): void {
    \org\allbinary\game\ag\ai\NumberOnOwnGroupSequenceAI::jclinit();
}

