// Generated Code Do Not Modify
namespace org\allbinary\game\layer\special;

class SpecialGameInputProcessor extends \org\allbinary\game\input\GameInputProcessor {
    public dynamic $collidableDestroyableDamageableLayer = null;
    public static bool $jci_SpecialGameInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_SpecialGameInputProcessor) {
            return;
        }
        self::$jci_SpecialGameInputProcessor = true;
    }

    public function initFields_SpecialGameInputProcessor(): this {
        return $this;
    }
    public function jinit_SpecialGameInputProcessor_1(dynamic $collidableDestroyableDamageableLayer): this {
        $this->jinit_GameInputProcessor_0();
        $this->initFields_SpecialGameInputProcessor();
        $this->collidableDestroyableDamageableLayer = $collidableDestroyableDamageableLayer;
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_SpecialGameInputProcessor(): void {
    \org\allbinary\game\layer\special\SpecialGameInputProcessor::jclinit();
}

