// Generated Code Do Not Modify
namespace org\allbinary\game\layer\special;

class SpecialAnalogLeftTriggerGameInputProcessor extends \org\allbinary\game\layer\special\SpecialGameInputProcessor {
    public static bool $jci_SpecialAnalogLeftTriggerGameInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_SpecialAnalogLeftTriggerGameInputProcessor) {
            return;
        }
        self::$jci_SpecialAnalogLeftTriggerGameInputProcessor = true;
    }

    public function initFields_SpecialAnalogLeftTriggerGameInputProcessor(): this {
        return $this;
    }
    public function jinit_SpecialAnalogLeftTriggerGameInputProcessor_1(dynamic $collidableDestroyableDamageableLayer): this {
        $this->jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer);
        $this->initFields_SpecialAnalogLeftTriggerGameInputProcessor();
        return $this;
    }
    public function processAnalog_3(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent, int $yAnalogValue): void {
        $this->collidableDestroyableDamageableLayer->leftTrigger_3($allbinaryLayerManager, $gameKeyEvent, $yAnalogValue);
    }
}

<<__DynamicallyCallable>>
function jclinit_SpecialAnalogLeftTriggerGameInputProcessor(): void {
    \org\allbinary\game\layer\special\SpecialAnalogLeftTriggerGameInputProcessor::jclinit();
}

