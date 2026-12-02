// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai;

class NullAI extends \org\allbinary\ai\ArtificialIntelligence {
    public static bool $jci_NullAI = false;

    public static function jclinit(): void {
        if (self::$jci_NullAI) {
            return;
        }
        self::$jci_NullAI = true;
    }

    public function initFields_NullAI(): this {
        return $this;
    }
    public function jinit_NullAI_0(): this {
        $this->jinit_ArtificialIntelligence_0();
        $this->initFields_NullAI();
        return $this;
    }
    public function processAI_1(dynamic $allBinaryLayerManager): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_NullAI(): void {
    \org\allbinary\game\ag\ai\NullAI::jclinit();
}

