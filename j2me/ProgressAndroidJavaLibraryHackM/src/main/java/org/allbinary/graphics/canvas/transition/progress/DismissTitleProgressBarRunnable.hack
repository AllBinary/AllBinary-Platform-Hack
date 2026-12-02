// Generated Code Do Not Modify
namespace org\allbinary\graphics\canvas\transition\progress;

class DismissTitleProgressBarRunnable extends \org\allbinary\graphics\canvas\transition\progress\ProgressRunnable {
    public dynamic $logUtil = null;
    public dynamic $ZOOM_OUT_AND_IN = null;
    public static bool $jci_DismissTitleProgressBarRunnable = false;

    public static function jclinit(): void {
        if (self::$jci_DismissTitleProgressBarRunnable) {
            return;
        }
        self::$jci_DismissTitleProgressBarRunnable = true;
    }

    public function initFields_DismissTitleProgressBarRunnable(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->ZOOM_OUT_AND_IN = \JR::arr(vec[\org\allbinary\animation\transition\TransistionTypes::getInstance_0()->ZOOM_OUT, \org\allbinary\animation\transition\TransistionTypes::getInstance_0()->ZOOM_IN]);
        return $this;
    }
    public function jinit_DismissTitleProgressBarRunnable_2(dynamic $midletActivity, dynamic $progressCanvas): this {
        $this->jinit_ProgressRunnable_2($midletActivity, $progressCanvas);
        $this->initFields_DismissTitleProgressBarRunnable();
        return $this;
    }
    public function run_0(): void {
        try {
            $this->midletActivity->onDismissProgress_1($this->ZOOM_OUT_AND_IN);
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
function jclinit_DismissTitleProgressBarRunnable(): void {
    \org\allbinary\graphics\canvas\transition\progress\DismissTitleProgressBarRunnable::jclinit();
}

