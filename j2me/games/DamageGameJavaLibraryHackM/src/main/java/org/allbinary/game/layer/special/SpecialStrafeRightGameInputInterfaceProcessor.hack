// Generated Code Do Not Modify
namespace org\allbinary\game\layer\special;

class SpecialStrafeRightGameInputInterfaceProcessor extends \org\allbinary\game\layer\special\SpecialGameInputInterfaceProcessor {
    public static bool $jci_SpecialStrafeRightGameInputInterfaceProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_SpecialStrafeRightGameInputInterfaceProcessor) {
            return;
        }
        self::$jci_SpecialStrafeRightGameInputInterfaceProcessor = true;
    }

    public function initFields_SpecialStrafeRightGameInputInterfaceProcessor(): this {
        return $this;
    }
    public function jinit_SpecialStrafeRightGameInputInterfaceProcessor_1(dynamic $collidableDestroyableDamageableLayer): this {
        $this->jinit_SpecialGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer);
        $this->initFields_SpecialStrafeRightGameInputInterfaceProcessor();
        return $this;
    }
    public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
        $this->specialGameInputInterface->strafeRight_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_SpecialStrafeRightGameInputInterfaceProcessor(): void {
    \org\allbinary\game\layer\special\SpecialStrafeRightGameInputInterfaceProcessor::jclinit();
}

