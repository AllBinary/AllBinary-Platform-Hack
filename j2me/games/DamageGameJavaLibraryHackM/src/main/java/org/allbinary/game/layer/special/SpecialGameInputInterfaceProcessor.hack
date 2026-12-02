// Generated Code Do Not Modify
namespace org\allbinary\game\layer\special;

class SpecialGameInputInterfaceProcessor extends \org\allbinary\game\input\GameInputProcessor {
    public dynamic $specialGameInputInterface = null;
    public static bool $jci_SpecialGameInputInterfaceProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_SpecialGameInputInterfaceProcessor) {
            return;
        }
        self::$jci_SpecialGameInputInterfaceProcessor = true;
    }

    public function initFields_SpecialGameInputInterfaceProcessor(): this {
        return $this;
    }
    public function jinit_SpecialGameInputInterfaceProcessor_1(dynamic $collidableDestroyableDamageableLayer): this {
        $this->jinit_GameInputProcessor_0();
        $this->initFields_SpecialGameInputInterfaceProcessor();
        $this->specialGameInputInterface = $collidableDestroyableDamageableLayer;
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_SpecialGameInputInterfaceProcessor(): void {
    \org\allbinary\game\layer\special\SpecialGameInputInterfaceProcessor::jclinit();
}

