// Generated Code Do Not Modify
namespace org\allbinary\game\layer\special;

class Special5GameInputProcessor extends \org\allbinary\game\layer\special\SpecialGameInputProcessor {
    public static bool $jci_Special5GameInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_Special5GameInputProcessor) {
            return;
        }
        self::$jci_Special5GameInputProcessor = true;
    }

    public function initFields_Special5GameInputProcessor(): this {
        return $this;
    }
    public function jinit_Special5GameInputProcessor_1(dynamic $collidableDestroyableDamageableLayer): this {
        $this->jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer);
        $this->initFields_Special5GameInputProcessor();
        return $this;
    }
    public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
        $this->collidableDestroyableDamageableLayer->special5_2($allbinaryLayerManager, $gameKeyEvent);
    }
}

<<__DynamicallyCallable>>
function jclinit_Special5GameInputProcessor(): void {
    \org\allbinary\game\layer\special\Special5GameInputProcessor::jclinit();
}

