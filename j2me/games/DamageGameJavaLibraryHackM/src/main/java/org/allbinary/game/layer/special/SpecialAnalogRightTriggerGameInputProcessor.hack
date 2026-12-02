// Generated Code Do Not Modify
namespace org\allbinary\game\layer\special;

class SpecialAnalogRightTriggerGameInputProcessor extends \org\allbinary\game\layer\special\SpecialGameInputProcessor {
    public static bool $jci_SpecialAnalogRightTriggerGameInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_SpecialAnalogRightTriggerGameInputProcessor) {
            return;
        }
        self::$jci_SpecialAnalogRightTriggerGameInputProcessor = true;
    }

    public function initFields_SpecialAnalogRightTriggerGameInputProcessor(): this {
        return $this;
    }
    public function jinit_SpecialAnalogRightTriggerGameInputProcessor_1(dynamic $collidableDestroyableDamageableLayer): this {
        $this->jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer);
        $this->initFields_SpecialAnalogRightTriggerGameInputProcessor();
        return $this;
    }
    public function processAnalog_3(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent, int $yAnalogValue): void {
        $this->collidableDestroyableDamageableLayer->rightTrigger_3($allbinaryLayerManager, $gameKeyEvent, $yAnalogValue);
    }
}

<<__DynamicallyCallable>>
function jclinit_SpecialAnalogRightTriggerGameInputProcessor(): void {
    \org\allbinary\game\layer\special\SpecialAnalogRightTriggerGameInputProcessor::jclinit();
}

