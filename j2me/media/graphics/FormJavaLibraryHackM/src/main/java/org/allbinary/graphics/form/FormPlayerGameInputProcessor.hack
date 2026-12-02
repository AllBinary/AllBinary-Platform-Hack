// Generated Code Do Not Modify
namespace org\allbinary\graphics\form;

class FormPlayerGameInputProcessor extends \org\allbinary\canvas\Processor {
    public dynamic $playerGameInputCompositeInterface = null;
    public static bool $jci_FormPlayerGameInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_FormPlayerGameInputProcessor) {
            return;
        }
        self::$jci_FormPlayerGameInputProcessor = true;
    }

    public function initFields_FormPlayerGameInputProcessor(): this {
        return $this;
    }
    public function jinit_FormPlayerGameInputProcessor_1(dynamic $playerGameInputCompositeInterface): this {
        $this->jinit_Processor_0();
        $this->initFields_FormPlayerGameInputProcessor();
        $this->playerGameInputCompositeInterface = $playerGameInputCompositeInterface;
        return $this;
    }
    public function process_0(): void {
        $this->playerGameInputCompositeInterface->getPlayerGameInput_0()->update_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_FormPlayerGameInputProcessor(): void {
    \org\allbinary\graphics\form\FormPlayerGameInputProcessor::jclinit();
}

