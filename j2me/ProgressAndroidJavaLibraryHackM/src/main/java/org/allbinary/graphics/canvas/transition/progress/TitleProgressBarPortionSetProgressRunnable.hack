// Generated Code Do Not Modify
namespace org\allbinary\graphics\canvas\transition\progress;

class TitleProgressBarPortionSetProgressRunnable extends \org\allbinary\graphics\canvas\transition\progress\ProgressRunnable {
    public dynamic $logUtil = null;
    public static bool $jci_TitleProgressBarPortionSetProgressRunnable = false;

    public static function jclinit(): void {
        if (self::$jci_TitleProgressBarPortionSetProgressRunnable) {
            return;
        }
        self::$jci_TitleProgressBarPortionSetProgressRunnable = true;
    }

    public function initFields_TitleProgressBarPortionSetProgressRunnable(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_TitleProgressBarPortionSetProgressRunnable_2(dynamic $midletActivity, dynamic $progressCanvas): this {
        $this->jinit_ProgressRunnable_2($midletActivity, $progressCanvas);
        $this->initFields_TitleProgressBarPortionSetProgressRunnable();
        return $this;
    }
    public function run_0(): void {
        try {
            $progressCanvas = $this->progressCanvas;
            $this->midletActivity->onSetProgress_2(\JR::d2i((\JR::f32($this->progressCanvas->getValue_0() + \JR::f32(\JR::ddiv($this->progressCanvas->getMaxValue_0(), \JR::f32($progressCanvas->getPortion_0())))))), $this->progressCanvas->getText_0());
        } catch (\Throwable $jxN80441) {
            $jcN80441 = \JR::caught($jxN80441);
            if (($jcN80441 is \java\lang\Exception)) {
                $e = $jcN80441;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->RUN, $e);
            } else {
                throw $jxN80441;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_TitleProgressBarPortionSetProgressRunnable(): void {
    \org\allbinary\graphics\canvas\transition\progress\TitleProgressBarPortionSetProgressRunnable::jclinit();
}

