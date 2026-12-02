// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai;

class ArrayAI extends \org\allbinary\game\ai\BasicAI {
    public dynamic $artificialIntelligenceInterfaceArray = null;
    public static bool $jci_ArrayAI = false;

    public static function jclinit(): void {
        if (self::$jci_ArrayAI) {
            return;
        }
        self::$jci_ArrayAI = true;
    }

    public function initFields_ArrayAI(): this {
        return $this;
    }
    public function jinit_ArrayAI_3(dynamic $artificialIntelligenceInterface, dynamic $ownerLayerInterface, dynamic $gameInput): this {
        $this->jinit_BasicAI_2($ownerLayerInterface, $gameInput);
        $this->initFields_ArrayAI();
        $this->artificialIntelligenceInterfaceArray = $artificialIntelligenceInterface;
        return $this;
    }
    public function processAI_1(dynamic $allBinaryLayerManager): void {
        $size = \JR::alen($this->artificialIntelligenceInterfaceArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $this->artificialIntelligenceInterfaceArray->a[$index]->processAI_1($allBinaryLayerManager);
        }
    }
    public function getArtificialIntelligenceInterface_0(): dynamic {
        return $this->artificialIntelligenceInterfaceArray;
    }
}

<<__DynamicallyCallable>>
function jclinit_ArrayAI(): void {
    \org\allbinary\game\ag\ai\ArrayAI::jclinit();
}

