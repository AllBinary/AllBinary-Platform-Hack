// Generated Code Do Not Modify
namespace org\allbinary\game\layer\special;

class Special1GameInputProcessor extends \org\allbinary\game\layer\special\SpecialGameInputProcessor {
    public static bool $jci_Special1GameInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_Special1GameInputProcessor) {
            return;
        }
        self::$jci_Special1GameInputProcessor = true;
    }

    public function initFields_Special1GameInputProcessor(): this {
        return $this;
    }
    public function jinit_Special1GameInputProcessor_1(dynamic $collidableDestroyableDamageableLayer): this {
        $this->jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer);
        $this->initFields_Special1GameInputProcessor();
        return $this;
    }
    public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
        $this->collidableDestroyableDamageableLayer->special1_2($allbinaryLayerManager, $gameKeyEvent);
    }
}

<<__DynamicallyCallable>>
function jclinit_Special1GameInputProcessor(): void {
    \org\allbinary\game\layer\special\Special1GameInputProcessor::jclinit();
}

