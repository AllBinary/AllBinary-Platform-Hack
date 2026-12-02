// Generated Code Do Not Modify
namespace org\allbinary\graphics\canvas\transition\progress;

class TitleProgressBarSetProgressRunnable extends \org\allbinary\graphics\canvas\transition\progress\ProgressRunnable {
    public dynamic $logUtil = null;
    public static bool $jci_TitleProgressBarSetProgressRunnable = false;

    public static function jclinit(): void {
        if (self::$jci_TitleProgressBarSetProgressRunnable) {
            return;
        }
        self::$jci_TitleProgressBarSetProgressRunnable = true;
    }

    public function initFields_TitleProgressBarSetProgressRunnable(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_TitleProgressBarSetProgressRunnable_2(dynamic $midletActivity, dynamic $progressCanvas): this {
        $this->jinit_ProgressRunnable_2($midletActivity, $progressCanvas);
        $this->initFields_TitleProgressBarSetProgressRunnable();
        return $this;
    }
    public function run_0(): void {
        try {
            $this->midletActivity->onSetProgress_2(\JR::d2i($this->progressCanvas->getValue_0()), $this->progressCanvas->getText_0());
        } catch (\Throwable $jxN79351) {
            $jcN79351 = \JR::caught($jxN79351);
            if (($jcN79351 is \java\lang\Exception)) {
                $e = $jcN79351;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->RUN, $e);
            } else {
                throw $jxN79351;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_TitleProgressBarSetProgressRunnable(): void {
    \org\allbinary\graphics\canvas\transition\progress\TitleProgressBarSetProgressRunnable::jclinit();
}

