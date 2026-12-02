// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class CommandRunnable extends \java\lang\Object_ implements \java\lang\Runnable {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $commandFormInputProcessor = null;
    public dynamic $command = null;
    public static bool $jci_CommandRunnable = false;

    public static function jclinit(): void {
        if (self::$jci_CommandRunnable) {
            return;
        }
        self::$jci_CommandRunnable = true;
    }

    public function initFields_CommandRunnable(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_CommandRunnable_2(dynamic $commandFormInputProcessor, dynamic $command): this {
        $this->jinit_Object_0();
        $this->initFields_CommandRunnable();
        $this->commandFormInputProcessor = $commandFormInputProcessor;
        $this->command = $command;
        return $this;
    }
    public function run_0(): void {
        try {
            $this->logUtil->putF_3($this->commonStrings->START_RUNNABLE, $this, $this->commonStrings->RUN);
            $canvas = $this->commandFormInputProcessor->getCanvas_0();
            $commandListener = $canvas->getCustomCommandListener_0();
            $commandListener->commandAction_2($this->command, $canvas);
            $this->logUtil->putF_3($this->commonStrings->END_RUNNABLE, $this, $this->commonStrings->RUN);
        } catch (\Throwable $jxN78268) {
            $jcN78268 = \JR::caught($jxN78268);
            if (($jcN78268 is \java\lang\Exception)) {
                $e = $jcN78268;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->RUN, $e);
            } else {
                throw $jxN78268;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_CommandRunnable(): void {
    \org\allbinary\game\displayable\canvas\CommandRunnable::jclinit();
}

