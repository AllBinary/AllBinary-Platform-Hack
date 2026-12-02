// Generated Code Do Not Modify
namespace org\allbinary\game\layer\special;

class SpecialStrafeLeftGameInputInterfaceProcessor extends \org\allbinary\game\layer\special\SpecialGameInputInterfaceProcessor {
    public static bool $jci_SpecialStrafeLeftGameInputInterfaceProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_SpecialStrafeLeftGameInputInterfaceProcessor) {
            return;
        }
        self::$jci_SpecialStrafeLeftGameInputInterfaceProcessor = true;
    }

    public function initFields_SpecialStrafeLeftGameInputInterfaceProcessor(): this {
        return $this;
    }
    public function jinit_SpecialStrafeLeftGameInputInterfaceProcessor_1(dynamic $collidableDestroyableDamageableLayer): this {
        $this->jinit_SpecialGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer);
        $this->initFields_SpecialStrafeLeftGameInputInterfaceProcessor();
        return $this;
    }
    public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
        $this->specialGameInputInterface->strafeLeft_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_SpecialStrafeLeftGameInputInterfaceProcessor(): void {
    \org\allbinary\game\layer\special\SpecialStrafeLeftGameInputInterfaceProcessor::jclinit();
}

