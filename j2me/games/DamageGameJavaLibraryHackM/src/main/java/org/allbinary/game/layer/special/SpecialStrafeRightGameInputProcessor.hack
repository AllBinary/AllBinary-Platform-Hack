// Generated Code Do Not Modify
namespace org\allbinary\game\layer\special;

class SpecialStrafeRightGameInputProcessor extends \org\allbinary\game\layer\special\SpecialGameInputProcessor {
    public static bool $jci_SpecialStrafeRightGameInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_SpecialStrafeRightGameInputProcessor) {
            return;
        }
        self::$jci_SpecialStrafeRightGameInputProcessor = true;
    }

    public function initFields_SpecialStrafeRightGameInputProcessor(): this {
        return $this;
    }
    public function jinit_SpecialStrafeRightGameInputProcessor_1(dynamic $collidableDestroyableDamageableLayer): this {
        $this->jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer);
        $this->initFields_SpecialStrafeRightGameInputProcessor();
        return $this;
    }
    public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
        $this->collidableDestroyableDamageableLayer->strafeRight_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_SpecialStrafeRightGameInputProcessor(): void {
    \org\allbinary\game\layer\special\SpecialStrafeRightGameInputProcessor::jclinit();
}

