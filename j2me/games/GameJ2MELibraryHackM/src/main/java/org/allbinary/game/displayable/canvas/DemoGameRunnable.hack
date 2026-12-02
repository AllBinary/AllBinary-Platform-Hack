// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class DemoGameRunnable extends \org\allbinary\game\displayable\canvas\GameRunnable {
    public dynamic $logUtil = null;
    public dynamic $demoCanvas = null;
    public dynamic $gameTickTimeDelayHelper = null;
    public static bool $jci_DemoGameRunnable = false;

    public static function jclinit(): void {
        if (self::$jci_DemoGameRunnable) {
            return;
        }
        self::$jci_DemoGameRunnable = true;
    }

    public function initFields_DemoGameRunnable(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->gameTickTimeDelayHelper = \org\allbinary\time\GameTickTimeDelayHelperFactory::getInstance_0();
        return $this;
    }
    public function jinit_DemoGameRunnable_1(dynamic $demoCanvas): this {
        $this->jinit_GameRunnable_0();
        $this->initFields_DemoGameRunnable();
        $this->demoCanvas = $demoCanvas;
        return $this;
    }
    public function run_0(): void {
        try {
            $this->demoCanvas->getLoopTimeHelperP_0()->setStartTime_1($this->gameTickTimeDelayHelper->setStartTime_0());
            $this->demoCanvas->processGame_0();
        } catch (\Throwable $jxN82124) {
            $jcN82124 = \JR::caught($jxN82124);
            if (($jcN82124 is \java\lang\Exception)) {
                $e = $jcN82124;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->RUN, $e);
            } else {
                throw $jxN82124;
            }
        }
    }
    public function processLoopSleep_0(): void {
        $this->demoCanvas->processLoopSleep_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_DemoGameRunnable(): void {
    \org\allbinary\game\displayable\canvas\DemoGameRunnable::jclinit();
}

