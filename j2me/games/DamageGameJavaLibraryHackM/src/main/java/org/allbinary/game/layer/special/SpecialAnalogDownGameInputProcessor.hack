// Generated Code Do Not Modify
namespace org\allbinary\game\layer\special;

class SpecialAnalogDownGameInputProcessor extends \org\allbinary\game\layer\special\SpecialGameInputProcessor {
    public static bool $jci_SpecialAnalogDownGameInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_SpecialAnalogDownGameInputProcessor) {
            return;
        }
        self::$jci_SpecialAnalogDownGameInputProcessor = true;
    }

    public function initFields_SpecialAnalogDownGameInputProcessor(): this {
        return $this;
    }
    public function jinit_SpecialAnalogDownGameInputProcessor_1(dynamic $collidableDestroyableDamageableLayer): this {
        $this->jinit_SpecialGameInputProcessor_1($collidableDestroyableDamageableLayer);
        $this->initFields_SpecialAnalogDownGameInputProcessor();
        return $this;
    }
    public function processAnalog_3(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent, int $yAnalogValue): void {
        $this->collidableDestroyableDamageableLayer->downAnalog_1($yAnalogValue);
    }
}

<<__DynamicallyCallable>>
function jclinit_SpecialAnalogDownGameInputProcessor(): void {
    \org\allbinary\game\layer\special\SpecialAnalogDownGameInputProcessor::jclinit();
}

