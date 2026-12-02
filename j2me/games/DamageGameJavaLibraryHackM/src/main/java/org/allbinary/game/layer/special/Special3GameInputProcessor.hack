// Generated Code Do Not Modify
namespace org\allbinary\game\layer\special;

class Special3GameInputProcessor extends \org\allbinary\game\layer\special\SpecialGameInputProcessor {
    public static bool $jci_Special3GameInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_Special3GameInputProcessor) {
            return;
        }
        self::$jci_Special3GameInputProcessor = true;
    }

    public function initFields_Special3GameInputProcessor(): this {
        return $this;
    }
    public function jinit_Special3GameInputProcessor_1(dynamic $collidableDestroyableDamageableLayer): this {
        $this->jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer);
        $this->initFields_Special3GameInputProcessor();
        return $this;
    }
    public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
        $this->collidableDestroyableDamageableLayer->special3_2($allbinaryLayerManager, $gameKeyEvent);
    }
}

<<__DynamicallyCallable>>
function jclinit_Special3GameInputProcessor(): void {
    \org\allbinary\game\layer\special\Special3GameInputProcessor::jclinit();
}

