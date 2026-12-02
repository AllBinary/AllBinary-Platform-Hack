// Generated Code Do Not Modify
namespace org\allbinary\game\layer\special;

class SpecialLeftGameInputProcessor extends \org\allbinary\game\layer\special\SpecialGameInputProcessor {
    public static bool $jci_SpecialLeftGameInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_SpecialLeftGameInputProcessor) {
            return;
        }
        self::$jci_SpecialLeftGameInputProcessor = true;
    }

    public function initFields_SpecialLeftGameInputProcessor(): this {
        return $this;
    }
    public function jinit_SpecialLeftGameInputProcessor_1(dynamic $collidableDestroyableDamageableLayer): this {
        $this->jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer);
        $this->initFields_SpecialLeftGameInputProcessor();
        return $this;
    }
    public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
        $this->collidableDestroyableDamageableLayer->left_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_SpecialLeftGameInputProcessor(): void {
    \org\allbinary\game\layer\special\SpecialLeftGameInputProcessor::jclinit();
}

