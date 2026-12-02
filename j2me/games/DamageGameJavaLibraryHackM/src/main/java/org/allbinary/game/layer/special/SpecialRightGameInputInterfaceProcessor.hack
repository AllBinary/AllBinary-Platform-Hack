// Generated Code Do Not Modify
namespace org\allbinary\game\layer\special;

class SpecialRightGameInputInterfaceProcessor extends \org\allbinary\game\layer\special\SpecialGameInputInterfaceProcessor {
    public static bool $jci_SpecialRightGameInputInterfaceProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_SpecialRightGameInputInterfaceProcessor) {
            return;
        }
        self::$jci_SpecialRightGameInputInterfaceProcessor = true;
    }

    public function initFields_SpecialRightGameInputInterfaceProcessor(): this {
        return $this;
    }
    public function jinit_SpecialRightGameInputInterfaceProcessor_1(dynamic $collidableDestroyableDamageableLayer): this {
        $this->jinit_SpecialGameInputInterfaceProcessor_1($collidableDestroyableDamageableLayer);
        $this->initFields_SpecialRightGameInputInterfaceProcessor();
        return $this;
    }
    public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
        $this->specialGameInputInterface->right_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_SpecialRightGameInputInterfaceProcessor(): void {
    \org\allbinary\game\layer\special\SpecialRightGameInputInterfaceProcessor::jclinit();
}

