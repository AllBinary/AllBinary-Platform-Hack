// Generated Code Do Not Modify
namespace org\allbinary\game\layer\special;

class SpecialDownGameInputProcessor extends \org\allbinary\game\layer\special\SpecialGameInputProcessor {
    public static bool $jci_SpecialDownGameInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_SpecialDownGameInputProcessor) {
            return;
        }
        self::$jci_SpecialDownGameInputProcessor = true;
    }

    public function initFields_SpecialDownGameInputProcessor(): this {
        return $this;
    }
    public function jinit_SpecialDownGameInputProcessor_1(dynamic $collidableDestroyableDamageableLayer): this {
        $this->jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer);
        $this->initFields_SpecialDownGameInputProcessor();
        return $this;
    }
    public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
        $this->collidableDestroyableDamageableLayer->down_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_SpecialDownGameInputProcessor(): void {
    \org\allbinary\game\layer\special\SpecialDownGameInputProcessor::jclinit();
}

