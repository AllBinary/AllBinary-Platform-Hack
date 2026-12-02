// Generated Code Do Not Modify
namespace org\allbinary\game\ag\layer\hud\basic;

class SetAndRemoveProcessor extends \org\allbinary\canvas\Processor {
    public dynamic $updateMeasurementProcessor = null;
    public static bool $jci_SetAndRemoveProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_SetAndRemoveProcessor) {
            return;
        }
        self::$jci_SetAndRemoveProcessor = true;
    }

    public function initFields_SetAndRemoveProcessor(): this {
        return $this;
    }
    public function jinit_SetAndRemoveProcessor_1(dynamic $updateMeasurementProcessor): this {
        $this->jinit_Processor_0();
        $this->initFields_SetAndRemoveProcessor();
        $this->updateMeasurementProcessor = $updateMeasurementProcessor;
        return $this;
    }
    public function process_0(): void {
        $this->updateMeasurementProcessor->setAndRemoveProcess_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_SetAndRemoveProcessor(): void {
    \org\allbinary\game\ag\layer\hud\basic\SetAndRemoveProcessor::jclinit();
}

