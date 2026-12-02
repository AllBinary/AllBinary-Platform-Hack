// Generated Code Do Not Modify
namespace org\allbinary\game\layer\special;

class SpecialFireGameInputProcessor extends \org\allbinary\game\layer\special\SpecialGameInputProcessor {
    public static bool $jci_SpecialFireGameInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_SpecialFireGameInputProcessor) {
            return;
        }
        self::$jci_SpecialFireGameInputProcessor = true;
    }

    public function initFields_SpecialFireGameInputProcessor(): this {
        return $this;
    }
    public function jinit_SpecialFireGameInputProcessor_1(dynamic $collidableDestroyableDamageableLayer): this {
        $this->jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer);
        $this->initFields_SpecialFireGameInputProcessor();
        return $this;
    }
    public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
        $this->collidableDestroyableDamageableLayer->fire_2($allbinaryLayerManager, $gameKeyEvent);
    }
}

<<__DynamicallyCallable>>
function jclinit_SpecialFireGameInputProcessor(): void {
    \org\allbinary\game\layer\special\SpecialFireGameInputProcessor::jclinit();
}

