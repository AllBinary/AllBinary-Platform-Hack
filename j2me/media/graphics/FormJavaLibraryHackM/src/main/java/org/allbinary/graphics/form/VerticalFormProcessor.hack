// Generated Code Do Not Modify
namespace org\allbinary\graphics\form;

class VerticalFormProcessor extends \org\allbinary\canvas\Processor {
    public dynamic $scrollCurrentSelectionForm = null;
    public static bool $jci_VerticalFormProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_VerticalFormProcessor) {
            return;
        }
        self::$jci_VerticalFormProcessor = true;
    }

    public function initFields_VerticalFormProcessor(): this {
        return $this;
    }
    public function jinit_VerticalFormProcessor_1(dynamic $scrollCurrentSelectionForm): this {
        $this->jinit_Processor_0();
        $this->initFields_VerticalFormProcessor();
        $this->scrollCurrentSelectionForm = $scrollCurrentSelectionForm;
        return $this;
    }
    public function process_0(): void {
        $this->scrollCurrentSelectionForm->processVerticalForm_0();
        $this->scrollCurrentSelectionForm->processor = \org\allbinary\canvas\Processor::getInstance_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_VerticalFormProcessor(): void {
    \org\allbinary\graphics\form\VerticalFormProcessor::jclinit();
}

