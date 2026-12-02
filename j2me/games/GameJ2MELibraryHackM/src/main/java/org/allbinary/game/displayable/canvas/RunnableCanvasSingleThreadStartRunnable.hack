// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class RunnableCanvasSingleThreadStartRunnable extends \org\allbinary\game\displayable\canvas\GameRunnable {
    public dynamic $logUtil = null;
    public dynamic $runnableCanvas = null;
    public static bool $jci_RunnableCanvasSingleThreadStartRunnable = false;

    public static function jclinit(): void {
        if (self::$jci_RunnableCanvasSingleThreadStartRunnable) {
            return;
        }
        self::$jci_RunnableCanvasSingleThreadStartRunnable = true;
    }

    public function initFields_RunnableCanvasSingleThreadStartRunnable(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_RunnableCanvasSingleThreadStartRunnable_1(dynamic $demoCanvas): this {
        $this->jinit_GameRunnable_0();
        $this->initFields_RunnableCanvasSingleThreadStartRunnable();
        $this->runnableCanvas = $demoCanvas;
        return $this;
    }
    public function run_0(): void {
        try {
            $this->runnableCanvas->run_0();
        } catch (\Throwable $jxN76035) {
            $jcN76035 = \JR::caught($jxN76035);
            if (($jcN76035 is \java\lang\Exception)) {
                $e = $jcN76035;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->RUN, $e);
            } else {
                throw $jxN76035;
            }
        }
    }
    public function processLoopSleep_0(): void {
        $this->runnableCanvas->processLoopSleep_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_RunnableCanvasSingleThreadStartRunnable(): void {
    \org\allbinary\game\displayable\canvas\RunnableCanvasSingleThreadStartRunnable::jclinit();
}

