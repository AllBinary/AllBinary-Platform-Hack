// Generated Code Do Not Modify
namespace org\allbinary\game\layer\special;

class SpecialRightGameInputProcessor extends \org\allbinary\game\layer\special\SpecialGameInputProcessor {
    public static bool $jci_SpecialRightGameInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_SpecialRightGameInputProcessor) {
            return;
        }
        self::$jci_SpecialRightGameInputProcessor = true;
    }

    public function initFields_SpecialRightGameInputProcessor(): this {
        return $this;
    }
    public function jinit_SpecialRightGameInputProcessor_1(dynamic $collidableDestroyableDamageableLayer): this {
        $this->jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer);
        $this->initFields_SpecialRightGameInputProcessor();
        return $this;
    }
    public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
        $this->collidableDestroyableDamageableLayer->right_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_SpecialRightGameInputProcessor(): void {
    \org\allbinary\game\layer\special\SpecialRightGameInputProcessor::jclinit();
}

