// Generated Code Do Not Modify
namespace org\allbinary\graphics\form;

class HorizontalFormProcessor extends \org\allbinary\canvas\Processor {
    public dynamic $scrollCurrentSelectionForm = null;
    public static bool $jci_HorizontalFormProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_HorizontalFormProcessor) {
            return;
        }
        self::$jci_HorizontalFormProcessor = true;
    }

    public function initFields_HorizontalFormProcessor(): this {
        return $this;
    }
    public function jinit_HorizontalFormProcessor_1(dynamic $scrollCurrentSelectionForm): this {
        $this->jinit_Processor_0();
        $this->initFields_HorizontalFormProcessor();
        $this->scrollCurrentSelectionForm = $scrollCurrentSelectionForm;
        return $this;
    }
    public function process_0(): void {
        $this->scrollCurrentSelectionForm->processHorizontalForm_0();
        $this->scrollCurrentSelectionForm->processor = \org\allbinary\canvas\Processor::getInstance_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_HorizontalFormProcessor(): void {
    \org\allbinary\graphics\form\HorizontalFormProcessor::jclinit();
}

