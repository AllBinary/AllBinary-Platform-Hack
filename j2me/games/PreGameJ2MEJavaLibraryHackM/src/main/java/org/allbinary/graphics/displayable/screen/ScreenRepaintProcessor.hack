// Generated Code Do Not Modify
namespace org\allbinary\graphics\displayable\screen;

class ScreenRepaintProcessor extends \org\allbinary\canvas\Processor {
    public dynamic $displayable = null;
    public static bool $jci_ScreenRepaintProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_ScreenRepaintProcessor) {
            return;
        }
        self::$jci_ScreenRepaintProcessor = true;
    }

    public function initFields_ScreenRepaintProcessor(): this {
        return $this;
    }
    public function jinit_ScreenRepaintProcessor_1(dynamic $displayable): this {
        $this->jinit_Processor_0();
        $this->initFields_ScreenRepaintProcessor();
        $this->displayable = $displayable;
        return $this;
    }
    public function process_0(): void {
        \org\allbinary\graphics\displayable\screen\ScreenRepaintUtil::repaint_1($this->displayable);
    }
}

<<__DynamicallyCallable>>
function jclinit_ScreenRepaintProcessor(): void {
    \org\allbinary\graphics\displayable\screen\ScreenRepaintProcessor::jclinit();
}

