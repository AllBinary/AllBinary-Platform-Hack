// Generated Code Do Not Modify
namespace org\allbinary\game\ag\layer\hud\basic;

class NextUnremoveableProcessor extends \org\allbinary\canvas\Processor {
    public dynamic $updateMeasurementProcessor = null;
    public static bool $jci_NextUnremoveableProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_NextUnremoveableProcessor) {
            return;
        }
        self::$jci_NextUnremoveableProcessor = true;
    }

    public function initFields_NextUnremoveableProcessor(): this {
        return $this;
    }
    public function jinit_NextUnremoveableProcessor_1(dynamic $updateMeasurementProcessor): this {
        $this->jinit_Processor_0();
        $this->initFields_NextUnremoveableProcessor();
        $this->updateMeasurementProcessor = $updateMeasurementProcessor;
        return $this;
    }
    public function process_0(): void {
        $this->updateMeasurementProcessor->setNextUnremoveableProcess_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_NextUnremoveableProcessor(): void {
    \org\allbinary\game\ag\layer\hud\basic\NextUnremoveableProcessor::jclinit();
}

