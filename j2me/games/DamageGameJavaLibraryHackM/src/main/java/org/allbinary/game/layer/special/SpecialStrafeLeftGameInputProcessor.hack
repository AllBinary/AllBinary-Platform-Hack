// Generated Code Do Not Modify
namespace org\allbinary\game\layer\special;

class SpecialStrafeLeftGameInputProcessor extends \org\allbinary\game\layer\special\SpecialGameInputProcessor {
    public static bool $jci_SpecialStrafeLeftGameInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_SpecialStrafeLeftGameInputProcessor) {
            return;
        }
        self::$jci_SpecialStrafeLeftGameInputProcessor = true;
    }

    public function initFields_SpecialStrafeLeftGameInputProcessor(): this {
        return $this;
    }
    public function jinit_SpecialStrafeLeftGameInputProcessor_1(dynamic $collidableDestroyableDamageableLayer): this {
        $this->jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer);
        $this->initFields_SpecialStrafeLeftGameInputProcessor();
        return $this;
    }
    public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
        $this->collidableDestroyableDamageableLayer->strafeLeft_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_SpecialStrafeLeftGameInputProcessor(): void {
    \org\allbinary\game\layer\special\SpecialStrafeLeftGameInputProcessor::jclinit();
}

