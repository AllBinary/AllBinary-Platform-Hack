// Generated Code Do Not Modify
namespace org\allbinary\midlet;

class ExitRunnable extends \java\lang\Object_ implements \java\lang\Runnable {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $midlet = null;
    public dynamic $processor = null;
    public bool $isProgress = false;
    public static bool $jci_ExitRunnable = false;

    public static function jclinit(): void {
        if (self::$jci_ExitRunnable) {
            return;
        }
        self::$jci_ExitRunnable = true;
    }

    public function initFields_ExitRunnable(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_ExitRunnable_3(dynamic $midlet, dynamic $processor, bool $isProgress): this {
        $this->jinit_Object_0();
        $this->initFields_ExitRunnable();
        $this->midlet = $midlet;
        $this->isProgress = $isProgress;
        $this->processor = $processor;
        return $this;
    }
    public function run_0(): void {
        try {
            $this->logUtil->putF_3($this->commonStrings->START_RUNNABLE, $this, $this->commonStrings->RUN);
            $this->midlet->destroyAppInRunnable_2(false, $this->isProgress);
            $this->midlet->setDisplay_1(\javax\microedition\lcdui\NullCanvas::$NULL_CANVAS);
            $this->midlet->notifyDestroyed_0();
            $this->logUtil->putF_3($this->commonStrings->END_RUNNABLE, $this, $this->commonStrings->RUN);
            $this->processor->process_0();
        } catch (\Throwable $jxN75485) {
            $jcN75485 = \JR::caught($jxN75485);
            if (($jcN75485 is \java\lang\Exception)) {
                $e = $jcN75485;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->RUN, $e);
            try {
                $this->processor->process_0();
            } catch (\Throwable $jxN75851) {
                $jcN75851 = \JR::caught($jxN75851);
                if (($jcN75851 is \java\lang\Exception)) {
                    $e2 = $jcN75851;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->RUN, $e);
                } else {
                    throw $jxN75851;
                }
            }
            } else {
                throw $jxN75485;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ExitRunnable(): void {
    \org\allbinary\midlet\ExitRunnable::jclinit();
}

