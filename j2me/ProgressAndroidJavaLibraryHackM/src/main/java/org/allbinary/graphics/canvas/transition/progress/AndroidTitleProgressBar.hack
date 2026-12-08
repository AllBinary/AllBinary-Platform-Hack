// Generated Code Do Not Modify
namespace org\allbinary\graphics\canvas\transition\progress;

class AndroidTitleProgressBar extends \org\allbinary\graphics\canvas\transition\progress\ProgressCanvas {
    public dynamic $showTitleProgressBarRunnable = null;
    public dynamic $dismissTitleProgressBarRunnable = null;
    public dynamic $progressDialogPortionSetProgressRunnable = null;
    public dynamic $progressDialogSetProgressRunnable = null;
    public dynamic $progressActivity = null;
    public int $portion = 0;
    public static bool $jci_AndroidTitleProgressBar = false;

    public static function jclinit(): void {
        if (self::$jci_AndroidTitleProgressBar) {
            return;
        }
        self::$jci_AndroidTitleProgressBar = true;
    }

    public function initFields_AndroidTitleProgressBar(): this {
        $this->showTitleProgressBarRunnable = (new \org\allbinary\graphics\canvas\transition\progress\AndroidTitleProgressBar_ShowTitleProgressBarRunnable())->jinit_AndroidTitleProgressBar_ShowTitleProgressBarRunnable_1($this);
        $this->dismissTitleProgressBarRunnable = (new \org\allbinary\graphics\canvas\transition\progress\AndroidTitleProgressBar_DismissTitleProgressBarRunnable())->jinit_AndroidTitleProgressBar_DismissTitleProgressBarRunnable_1($this);
        $this->progressDialogPortionSetProgressRunnable = (new \org\allbinary\graphics\canvas\transition\progress\AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable())->jinit_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable_1($this);
        $this->progressDialogSetProgressRunnable = (new \org\allbinary\graphics\canvas\transition\progress\AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable())->jinit_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable_1($this);
        $this->progressActivity = \org\allbinary\android\activity\NullProgressActivity::$NULL_PROGRESS_ACTIVITY;
        $this->portion = 0;
        return $this;
    }
    public function jinit_AndroidTitleProgressBar_3(dynamic $title, dynamic $backgroundBasicColor, dynamic $foregroundBasicColor): this {
        $this->jinit_ProgressCanvas_3($title, $backgroundBasicColor, $foregroundBasicColor);
        $this->initFields_AndroidTitleProgressBar();
        return $this;
    }
    public function init_1_ProgressActivityInterface(dynamic $activity): void {
        $this->progressActivity = $activity;
    }
    public function isInitialized_0(): bool {
        if ((!\JR::same($this->progressActivity, \org\allbinary\android\activity\NullProgressActivity::$NULL_PROGRESS_ACTIVITY))) {
            return true;
        } else {
            return false;
        }
    }
    public function start_0(): void {
        try {
            $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->START_METHOD_NAME);
            parent::start_0();
            $this->progressActivity->runOnUiThread_1($this->showTitleProgressBarRunnable);
        } catch (\Throwable $jxN82317) {
            $jcN82317 = \JR::caught($jxN82317);
            if (($jcN82317 is \java\lang\Exception)) {
                $e = $jcN82317;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->START_METHOD_NAME, $e);
            } else {
                throw $jxN82317;
            }
        }
    }
    public function end_0(): void {
        try {
            $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->END_METHOD_NAME);
            $this->progressActivity->runOnUiThread_1($this->dismissTitleProgressBarRunnable);
            parent::end_0();
        } catch (\Throwable $jxN82594) {
            $jcN82594 = \JR::caught($jxN82594);
            if (($jcN82594 is \java\lang\Exception)) {
                $e = $jcN82594;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->END_METHOD_NAME, $e);
            } else {
                throw $jxN82594;
            }
        }
    }
    public function addPortion_3(int $value, dynamic $text, int $index): void {
        try {
            parent::addPortion_3($value, $text, $index);
            $this->portion = $value;
            $this->progressActivity->runOnUiThread_1($this->progressDialogPortionSetProgressRunnable);
        } catch (\Throwable $jxN82871) {
            $jcN82871 = \JR::caught($jxN82871);
            if (($jcN82871 is \java\lang\Exception)) {
                $e = $jcN82871;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->ADD_PORTION, $e);
            } else {
                throw $jxN82871;
            }
        }
    }
    public function addNormalPortion_2(int $value, dynamic $text): void {
        try {
            parent::addNormalPortion_2($value, $text);
            $this->portion = $value;
            $this->progressActivity->runOnUiThread_1($this->progressDialogPortionSetProgressRunnable);
        } catch (\Throwable $jxN83174) {
            $jcN83174 = \JR::caught($jxN83174);
            if (($jcN83174 is \java\lang\Exception)) {
                $e = $jcN83174;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->ADD_PORTION, $e);
            } else {
                throw $jxN83174;
            }
        }
    }
    public function setValue_1(int $value): void {
        try {
            parent::setValue_1($value);
            $this->progressActivity->runOnUiThread_1($this->progressDialogSetProgressRunnable);
        } catch (\Throwable $jxN83456) {
            $jcN83456 = \JR::caught($jxN83456);
            if (($jcN83456 is \java\lang\Exception)) {
                $e = $jcN83456;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'setValue', $e);
            } else {
                throw $jxN83456;
            }
        }
    }
    public function waitUntilDisplayed_0(): void {
    }
    public function paint_1(dynamic $graphics): void {
    }
    public function init_1_AllBinaryMidlet(dynamic $a1): void {
        (new \ReflectionMethod(parent::class, 'init_1'))->invoke($this, $a1);
    }
    public function init_1(dynamic $a1): void {
        if (\JR::isA($a1, 'ProgressActivityInterface')) {
            $this->init_1_ProgressActivityInterface($a1); return;
        }
        if (\JR::isA($a1, 'AllBinaryMidlet')) {
            $this->init_1_AllBinaryMidlet($a1); return;
        }
        $this->init_1_ProgressActivityInterface($a1); return;
    }
}

class AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable extends \java\lang\Object_ implements \java\lang\Runnable {
    public dynamic $androidTitleProgressBar = null;
    public static bool $jci_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable = false;

    public static function jclinit(): void {
        if (self::$jci_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable) {
            return;
        }
        self::$jci_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable = true;
    }

    public function initFields_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable(): this {
        return $this;
    }
        public function jinit_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable_1(dynamic $androidTitleProgressBar): this {
            $this->jinit_Object_0();
            $this->initFields_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable();
            $this->androidTitleProgressBar = $androidTitleProgressBar;
            return $this;
        }
        public function run_0(): void {
            $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            try {
                $value = \JR::d2i($this->androidTitleProgressBar->getValue_0());
                $this->androidTitleProgressBar->progressActivity->onTitleProgressBarSetProgress_1($value);
            } catch (\Throwable $jxN80090) {
                $jcN80090 = \JR::caught($jxN80090);
                if (($jcN80090 is \java\lang\Exception)) {
                    $e = $jcN80090;
                $logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->RUN, $e);
                } else {
                    throw $jxN80090;
                }
            }
        }
}

class AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable extends \java\lang\Object_ implements \java\lang\Runnable {
    public dynamic $androidTitleProgressBar = null;
    public static bool $jci_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable = false;

    public static function jclinit(): void {
        if (self::$jci_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable) {
            return;
        }
        self::$jci_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable = true;
    }

    public function initFields_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable(): this {
        return $this;
    }
        public function jinit_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable_1(dynamic $androidTitleProgressBar): this {
            $this->jinit_Object_0();
            $this->initFields_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable();
            $this->androidTitleProgressBar = $androidTitleProgressBar;
            return $this;
        }
        public function run_0(): void {
            $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            try {
                $value = \JR::d2i((($this->androidTitleProgressBar->getValue_0() + \JR::ddiv($this->androidTitleProgressBar->getMaxValue_0(), $this->androidTitleProgressBar->portion))));
                $this->androidTitleProgressBar->progressActivity->onTitleProgressBarSetProgress_1($value);
            } catch (\Throwable $jxN80562) {
                $jcN80562 = \JR::caught($jxN80562);
                if (($jcN80562 is \java\lang\Exception)) {
                    $e = $jcN80562;
                $logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->RUN, $e);
                } else {
                    throw $jxN80562;
                }
            }
        }
}

class AndroidTitleProgressBar_ShowTitleProgressBarRunnable extends \java\lang\Object_ implements \java\lang\Runnable {
    public dynamic $androidTitleProgressBar = null;
    public static bool $jci_AndroidTitleProgressBar_ShowTitleProgressBarRunnable = false;

    public static function jclinit(): void {
        if (self::$jci_AndroidTitleProgressBar_ShowTitleProgressBarRunnable) {
            return;
        }
        self::$jci_AndroidTitleProgressBar_ShowTitleProgressBarRunnable = true;
    }

    public function initFields_AndroidTitleProgressBar_ShowTitleProgressBarRunnable(): this {
        return $this;
    }
        public function jinit_AndroidTitleProgressBar_ShowTitleProgressBarRunnable_1(dynamic $androidTitleProgressBar): this {
            $this->jinit_Object_0();
            $this->initFields_AndroidTitleProgressBar_ShowTitleProgressBarRunnable();
            $this->androidTitleProgressBar = $androidTitleProgressBar;
            return $this;
        }
        public function run_0(): void {
            $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            try {
                $maxValue = \JR::d2i($this->androidTitleProgressBar->getMaxValue_0());
                $this->androidTitleProgressBar->progressActivity->onShowTitleProgressBar_2($maxValue, false);
            } catch (\Throwable $jxN81086) {
                $jcN81086 = \JR::caught($jxN81086);
                if (($jcN81086 is \java\lang\Exception)) {
                    $e = $jcN81086;
                $logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->RUN, $e);
                } else {
                    throw $jxN81086;
                }
            }
        }
}

class AndroidTitleProgressBar_DismissTitleProgressBarRunnable extends \java\lang\Object_ implements \java\lang\Runnable {
    public dynamic $androidTitleProgressBar = null;
    public static bool $jci_AndroidTitleProgressBar_DismissTitleProgressBarRunnable = false;

    public static function jclinit(): void {
        if (self::$jci_AndroidTitleProgressBar_DismissTitleProgressBarRunnable) {
            return;
        }
        self::$jci_AndroidTitleProgressBar_DismissTitleProgressBarRunnable = true;
    }

    public function initFields_AndroidTitleProgressBar_DismissTitleProgressBarRunnable(): this {
        return $this;
    }
        public function jinit_AndroidTitleProgressBar_DismissTitleProgressBarRunnable_1(dynamic $androidTitleProgressBar): this {
            $this->jinit_Object_0();
            $this->initFields_AndroidTitleProgressBar_DismissTitleProgressBarRunnable();
            $this->androidTitleProgressBar = $androidTitleProgressBar;
            return $this;
        }
        public function run_0(): void {
            $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            try {
                $this->androidTitleProgressBar->progressActivity->onDismissTitleProgressBar_0();
            } catch (\Throwable $jxN81562) {
                $jcN81562 = \JR::caught($jxN81562);
                if (($jcN81562 is \java\lang\Exception)) {
                    $e = $jcN81562;
                $logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->RUN, $e);
                } else {
                    throw $jxN81562;
                }
            }
        }
}

<<__DynamicallyCallable>>
function jclinit_AndroidTitleProgressBar(): void {
    \org\allbinary\graphics\canvas\transition\progress\AndroidTitleProgressBar::jclinit();
    \org\allbinary\graphics\canvas\transition\progress\AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable::jclinit();
    \org\allbinary\graphics\canvas\transition\progress\AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable::jclinit();
    \org\allbinary\graphics\canvas\transition\progress\AndroidTitleProgressBar_ShowTitleProgressBarRunnable::jclinit();
    \org\allbinary\graphics\canvas\transition\progress\AndroidTitleProgressBar_DismissTitleProgressBarRunnable::jclinit();
}

