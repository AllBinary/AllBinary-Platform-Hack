// Generated Code Do Not Modify
namespace org\allbinary\android;

class ToastUtil extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_ToastUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ToastUtil) {
            return;
        }
        self::$jci_ToastUtil = true;
        self::$instance = (new \org\allbinary\android\ToastUtil())->jinit_ToastUtil_0();
    }

    public function initFields_ToastUtil(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }

    public function jinit_ToastUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ToastUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function makeToast_4(dynamic $view, dynamic $context, dynamic $message, int $time): void {
        $view->post_1((new \org\allbinary\android\ToastUtil_MakeToast())->jinit_ToastUtil_MakeToast_3($context, $message, $time));
    }
}

class ToastUtil_MakeToast extends \java\lang\Object_ implements \java\lang\Runnable {
    public dynamic $context = null;
    public dynamic $string = null;
    public int $time = 0;
    public static bool $jci_ToastUtil_MakeToast = false;

    public static function jclinit(): void {
        if (self::$jci_ToastUtil_MakeToast) {
            return;
        }
        self::$jci_ToastUtil_MakeToast = true;
    }

    public function initFields_ToastUtil_MakeToast(): this {
        return $this;
    }
        public function jinit_ToastUtil_MakeToast_3(dynamic $context, dynamic $string, int $time): this {
            $this->jinit_Object_0();
            $this->initFields_ToastUtil_MakeToast();
            $this->context = $context;
            $this->string = $string;
            $this->time = $time;
            return $this;
        }
        public function run_0(): void {
            $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
            try {
                \android\widget\Toast::makeText_3($this->context, $this->string, $this->time)->show_0();
            } catch (\Throwable $jxN68023) {
                $jcN68023 = \JR::caught($jxN68023);
                if (($jcN68023 is \java\lang\Exception)) {
                    $e = $jcN68023;
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->RUN, $e);
                } else {
                    throw $jxN68023;
                }
            }
        }
}

<<__DynamicallyCallable>>
function jclinit_ToastUtil(): void {
    \org\allbinary\android\ToastUtil::jclinit();
    \org\allbinary\android\ToastUtil_MakeToast::jclinit();
}

