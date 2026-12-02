// Generated Code Do Not Modify
namespace org\allbinary\midlet;

class MidletExitProcessor extends \org\allbinary\canvas\Processor {
    public dynamic $midlet = null;
    public static bool $jci_MidletExitProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_MidletExitProcessor) {
            return;
        }
        self::$jci_MidletExitProcessor = true;
    }

    public function initFields_MidletExitProcessor(): this {
        return $this;
    }
    public function jinit_MidletExitProcessor_1(dynamic $midlet): this {
        $this->jinit_Processor_0();
        $this->initFields_MidletExitProcessor();
        $this->midlet = $midlet;
        return $this;
    }
    public function process_0(): void {
        \java\lang\System::exit_1(0);
    }
}

<<__DynamicallyCallable>>
function jclinit_MidletExitProcessor(): void {
    \org\allbinary\midlet\MidletExitProcessor::jclinit();
}

