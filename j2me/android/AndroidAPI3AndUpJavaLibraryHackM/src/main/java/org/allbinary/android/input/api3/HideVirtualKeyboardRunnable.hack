// Generated Code Do Not Modify
namespace org\allbinary\android\input\api3;

class HideVirtualKeyboardRunnable extends \java\lang\Object_ implements \java\lang\Runnable {
    public dynamic $logUtil = null;
    public dynamic $activity = null;
    public static bool $jci_HideVirtualKeyboardRunnable = false;

    public static function jclinit(): void {
        if (self::$jci_HideVirtualKeyboardRunnable) {
            return;
        }
        self::$jci_HideVirtualKeyboardRunnable = true;
    }

    public function initFields_HideVirtualKeyboardRunnable(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_HideVirtualKeyboardRunnable_1(dynamic $activity): this {
        $this->jinit_Object_0();
        $this->initFields_HideVirtualKeyboardRunnable();
        $this->activity = $activity;
        return $this;
    }
    public function run_0(): void {
        $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        try {
            $inputMethodManager = $this->activity->getSystemService_1(\android\content\Context::$INPUT_METHOD_SERVICE);
            $viewCompositeInterface = $this->activity;
            if (($viewCompositeInterface === null)) {
                \org\allbinary\logic\communication\log\ForcedLogUtil::log_2('Activity Null', $this);
            }
            $view = $viewCompositeInterface->getView_0();
            if (($view->getWindowToken_0() === null)) {
                $this->logUtil->putF_3('Unable to hide virtual keyboard as window token is null - This usually happens during loading when the view is not attached to a window', $this, $commonStrings->RUN);
                return;
            }
            $token = $view->getWindowToken_0();
            $inputMethodManager->hideSoftInputFromWindow_2($token, 0);
        } catch (\Throwable $jxN67693) {
            $jcN67693 = \JR::caught($jxN67693);
            if (($jcN67693 is \java\lang\Exception)) {
                $e = $jcN67693;
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->RUN, $e);
            } else {
                throw $jxN67693;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_HideVirtualKeyboardRunnable(): void {
    \org\allbinary\android\input\api3\HideVirtualKeyboardRunnable::jclinit();
}

