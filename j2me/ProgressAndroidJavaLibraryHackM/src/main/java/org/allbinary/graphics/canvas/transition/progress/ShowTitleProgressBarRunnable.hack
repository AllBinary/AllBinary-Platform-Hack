// Generated Code Do Not Modify
namespace org\allbinary\graphics\canvas\transition\progress;

class ShowTitleProgressBarRunnable extends \org\allbinary\graphics\canvas\transition\progress\ProgressRunnable {
    public dynamic $logUtil = null;
    public dynamic $FADE_IN_HALF = null;
    public static bool $jci_ShowTitleProgressBarRunnable = false;

    public static function jclinit(): void {
        if (self::$jci_ShowTitleProgressBarRunnable) {
            return;
        }
        self::$jci_ShowTitleProgressBarRunnable = true;
    }

    public function initFields_ShowTitleProgressBarRunnable(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->FADE_IN_HALF = \JR::arr(vec[\org\allbinary\animation\transition\TransistionTypes::getInstance_0()->FADE_IN_TO_HALF_ALPHA, \org\allbinary\animation\transition\TransistionTypes::getInstance_0()->FADE_IN_FROM_HALF_ALPHA]);
        return $this;
    }
    public function jinit_ShowTitleProgressBarRunnable_2(dynamic $midletActivity, dynamic $progressCanvas): this {
        $this->jinit_ProgressRunnable_2($midletActivity, $progressCanvas);
        $this->initFields_ShowTitleProgressBarRunnable();
        return $this;
    }
    public function run_0(): void {
        try {
            $this->midletActivity->onShowProgress_2(false, $this->FADE_IN_HALF);
        } catch (\Throwable $jxN79540) {
            $jcN79540 = \JR::caught($jxN79540);
            if (($jcN79540 is \java\lang\Exception)) {
                $e = $jcN79540;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->RUN, $e);
            } else {
                throw $jxN79540;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ShowTitleProgressBarRunnable(): void {
    \org\allbinary\graphics\canvas\transition\progress\ShowTitleProgressBarRunnable::jclinit();
}

