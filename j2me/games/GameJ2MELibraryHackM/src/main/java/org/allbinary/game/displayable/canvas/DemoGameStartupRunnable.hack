// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class DemoGameStartupRunnable extends \org\allbinary\thread\ABRunnable {
    public dynamic $logUtil = null;
    public dynamic $demoCanvas = null;
    public static bool $jci_DemoGameStartupRunnable = false;
    public static int $TYPE = 4;

    public static function jclinit(): void {
        if (self::$jci_DemoGameStartupRunnable) {
            return;
        }
        self::$jci_DemoGameStartupRunnable = true;
    }

    public function initFields_DemoGameStartupRunnable(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_DemoGameStartupRunnable_1(dynamic $demoCanvas): this {
        $this->jinit_ABRunnable_0();
        $this->initFields_DemoGameStartupRunnable();
        $this->demoCanvas = $demoCanvas;
        return $this;
    }
    public function run_0(): void {
        try {
            $this->setRunning_1(true);
            $this->demoCanvas->stopGameDemo_0();
            $this->demoCanvas->create_0();
            $this->demoCanvas->start_0();
            $this->setRunning_1(false);
        } catch (\Throwable $jxN81945) {
            $jcN81945 = \JR::caught($jxN81945);
            if (($jcN81945 is \java\lang\Exception)) {
                $e = $jcN81945;
            $this->setRunning_1(false);
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->RUN, $e);
            } else {
                throw $jxN81945;
            }
        }
    }
    public function getType_0(): int {
        return self::$TYPE;
    }
}

<<__DynamicallyCallable>>
function jclinit_DemoGameStartupRunnable(): void {
    \org\allbinary\game\displayable\canvas\DemoGameStartupRunnable::jclinit();
}

