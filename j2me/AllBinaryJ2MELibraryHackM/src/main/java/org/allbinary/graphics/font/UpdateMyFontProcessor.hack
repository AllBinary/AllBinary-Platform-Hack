// Generated Code Do Not Modify
namespace org\allbinary\graphics\font;

class UpdateMyFontProcessor extends \org\allbinary\graphics\font\MyFontProcessor {
    public dynamic $updateMeasurementProcessor = null;
    public static bool $jci_UpdateMyFontProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_UpdateMyFontProcessor) {
            return;
        }
        self::$jci_UpdateMyFontProcessor = true;
    }

    public function initFields_UpdateMyFontProcessor(): this {
        return $this;
    }
    public function jinit_UpdateMyFontProcessor_1(dynamic $keyValueDrawCharArray): this {
        $this->jinit_MyFontProcessor_0();
        $this->initFields_UpdateMyFontProcessor();
        $this->updateMeasurementProcessor = $keyValueDrawCharArray;
        return $this;
    }
    public function process_1(dynamic $graphics): void {
        $this->updateMeasurementProcessor->updateMeasurement_1($graphics);
    }
}

<<__DynamicallyCallable>>
function jclinit_UpdateMyFontProcessor(): void {
    \org\allbinary\graphics\font\UpdateMyFontProcessor::jclinit();
}

