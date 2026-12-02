// Generated Code Do Not Modify
namespace org\allbinary\game\layer\special;

class SpecialUpGameInputProcessor extends \org\allbinary\game\layer\special\SpecialGameInputProcessor {
    public static bool $jci_SpecialUpGameInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_SpecialUpGameInputProcessor) {
            return;
        }
        self::$jci_SpecialUpGameInputProcessor = true;
    }

    public function initFields_SpecialUpGameInputProcessor(): this {
        return $this;
    }
    public function jinit_SpecialUpGameInputProcessor_1(dynamic $collidableDestroyableDamageableLayer): this {
        $this->jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer);
        $this->initFields_SpecialUpGameInputProcessor();
        return $this;
    }
    public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
        $this->collidableDestroyableDamageableLayer->up_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_SpecialUpGameInputProcessor(): void {
    \org\allbinary\game\layer\special\SpecialUpGameInputProcessor::jclinit();
}

