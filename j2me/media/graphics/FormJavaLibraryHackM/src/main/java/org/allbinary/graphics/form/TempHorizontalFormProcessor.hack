// Generated Code Do Not Modify
namespace org\allbinary\graphics\form;

class TempHorizontalFormProcessor extends \org\allbinary\canvas\Processor {
    public dynamic $scrollCurrentSelectionForm = null;
    public static bool $jci_TempHorizontalFormProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_TempHorizontalFormProcessor) {
            return;
        }
        self::$jci_TempHorizontalFormProcessor = true;
    }

    public function initFields_TempHorizontalFormProcessor(): this {
        return $this;
    }
    public function jinit_TempHorizontalFormProcessor_1(dynamic $scrollCurrentSelectionForm): this {
        $this->jinit_Processor_0();
        $this->initFields_TempHorizontalFormProcessor();
        $this->scrollCurrentSelectionForm = $scrollCurrentSelectionForm;
        return $this;
    }
    public function process_0(): void {
        $this->scrollCurrentSelectionForm->processTempHorizontalForm_0();
        $this->scrollCurrentSelectionForm->processor = \org\allbinary\canvas\Processor::getInstance_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_TempHorizontalFormProcessor(): void {
    \org\allbinary\graphics\form\TempHorizontalFormProcessor::jclinit();
}

