// Generated Code Do Not Modify
namespace org\allbinary\game\layer\special;

class Special4GameInputProcessor extends \org\allbinary\game\layer\special\SpecialGameInputProcessor {
    public static bool $jci_Special4GameInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_Special4GameInputProcessor) {
            return;
        }
        self::$jci_Special4GameInputProcessor = true;
    }

    public function initFields_Special4GameInputProcessor(): this {
        return $this;
    }
    public function jinit_Special4GameInputProcessor_1(dynamic $collidableDestroyableDamageableLayer): this {
        $this->jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer);
        $this->initFields_Special4GameInputProcessor();
        return $this;
    }
    public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
        $this->collidableDestroyableDamageableLayer->special4_2($allbinaryLayerManager, $gameKeyEvent);
    }
}

<<__DynamicallyCallable>>
function jclinit_Special4GameInputProcessor(): void {
    \org\allbinary\game\layer\special\Special4GameInputProcessor::jclinit();
}

