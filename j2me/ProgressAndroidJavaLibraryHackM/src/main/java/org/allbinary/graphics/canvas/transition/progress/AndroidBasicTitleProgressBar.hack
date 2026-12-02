// Generated Code Do Not Modify
namespace org\allbinary\graphics\canvas\transition\progress;

class AndroidBasicTitleProgressBar extends \org\allbinary\graphics\canvas\transition\progress\ProgressCanvas implements \org\allbinary\graphics\displayable\event\DisplayChangeEventListener {
    public dynamic $showTitleProgressBarRunnable = null;
    public dynamic $dismissTitleProgressBarRunnable = null;
    public dynamic $titleProgressDialogPortionSetProgressRunnable = null;
    public dynamic $titleProgressDialogSetProgressRunnable = null;
    public dynamic $midletActivity = null;
    public int $portion = 0;
    public dynamic $IMAGE = null;
    public dynamic $image = null;
    public dynamic $animation = null;
    public static bool $jci_AndroidBasicTitleProgressBar = false;
    public static dynamic $RESOURCE = 'ProgressImage';
    public static int $background = 0;

    public static function jclinit(): void {
        if (self::$jci_AndroidBasicTitleProgressBar) {
            return;
        }
        self::$jci_AndroidBasicTitleProgressBar = true;
    }

    public function initFields_AndroidBasicTitleProgressBar(): this {
        $this->showTitleProgressBarRunnable = \org\allbinary\thread\NullRunnable::getInstance_0();
        $this->dismissTitleProgressBarRunnable = \org\allbinary\thread\NullRunnable::getInstance_0();
        $this->titleProgressDialogPortionSetProgressRunnable = \org\allbinary\thread\NullRunnable::getInstance_0();
        $this->titleProgressDialogSetProgressRunnable = \org\allbinary\thread\NullRunnable::getInstance_0();
        $this->midletActivity = \org\allbinary\AndroidUtil::$NULL_ACTIVITY;
        $this->portion = 0;
        $this->IMAGE = \JR::newArray(4, null);
        $this->image = \javax\microedition\lcdui\NullImage::$NULL_IMAGE;
        $this->animation = \org\allbinary\animation\NullAnimationFactory::getFactoryInstance_0()->getInstance_1(0);
        return $this;
    }
    public function jinit_AndroidBasicTitleProgressBar_3(dynamic $title, dynamic $backgroundBasicColor, dynamic $foregroundBasicColor): this {
        $this->jinit_ProgressCanvas_3($title, $backgroundBasicColor, $foregroundBasicColor);
        $this->initFields_AndroidBasicTitleProgressBar();
        $this->init_0();
        \org\allbinary\graphics\displayable\event\DisplayChangeEventHandler::getInstance_0()->addListenerInterface_1($this);
        $size = \JR::alen($this->IMAGE);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $this->IMAGE->a[$index] = \javax\microedition\lcdui\NullImage::$NULL_IMAGE;
        }
        return $this;
    }
    public function init_0(): void {
        try {
            if ((self::$background != 0)) {
                \org\allbinary\data\resource\ResourceUtil::getInstance_0()->addResource_2(self::$RESOURCE, \JR::box('Integer', self::$background));
                \org\allbinary\image\GameFeatureImageCacheFactory::init_0();
                $this->image = \org\allbinary\image\ImageCacheFactory::getInstance_0()->getWithKey_1(self::$RESOURCE);
            }
        } catch (\Throwable $jxN86634) {
            $jcN86634 = \JR::caught($jxN86634);
            if (($jcN86634 is \java\lang\Exception)) {
                $e = $jcN86634;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->INIT, $e);
            } else {
                throw $jxN86634;
            }
        }
    }
    public function initActivity_1(dynamic $activity): void {
        try {
            if (($this->midletActivity !== $activity)) {
                $this->midletActivity = $activity;
                $this->showTitleProgressBarRunnable = (new \org\allbinary\graphics\canvas\transition\progress\ShowTitleProgressBarRunnable())->jinit_ShowTitleProgressBarRunnable_2($this->midletActivity, $this);
                $this->dismissTitleProgressBarRunnable = (new \org\allbinary\graphics\canvas\transition\progress\DismissTitleProgressBarRunnable())->jinit_DismissTitleProgressBarRunnable_2($this->midletActivity, $this);
                $this->titleProgressDialogSetProgressRunnable = (new \org\allbinary\graphics\canvas\transition\progress\TitleProgressBarSetProgressRunnable())->jinit_TitleProgressBarSetProgressRunnable_2($this->midletActivity, $this);
                $this->titleProgressDialogPortionSetProgressRunnable = (new \org\allbinary\graphics\canvas\transition\progress\TitleProgressBarPortionSetProgressRunnable())->jinit_TitleProgressBarPortionSetProgressRunnable_2($this->midletActivity, $this);
                $this->loadProgressImages_0();
            }
            $this->updateCurrent_0();
        } catch (\Throwable $jxN86974) {
            $jcN86974 = \JR::caught($jxN86974);
            if (($jcN86974 is \java\lang\Exception)) {
                $e = $jcN86974;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->INIT, $e);
            } else {
                throw $jxN86974;
            }
        }
    }
    public function updateCurrent_0(): void {
        try {
            if ((!$this->isBackground_0())) {
                $this->animation = \org\allbinary\animation\NullAnimationFactory::getFactoryInstance_0()->getInstance_1(0);
            } else if ((self::$background != 0)) {
                $displayInfo = \org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0();
                $currentImage = \JR::nul();
                if ($displayInfo->isPortrait_0()) {
                    $currentImage = $this->getImage_1(0);
                } else {
                    $currentImage = $this->getImage_1(2);
                }
                if (($currentImage === null)) {
                    $this->animation = \org\allbinary\animation\NullAnimationFactory::getFactoryInstance_0()->getInstance_1(0);
                } else {
                    $this->animation = (new \org\allbinary\animation\image\ImageAnimation())->jinit_ImageAnimation_2($currentImage, \org\allbinary\animation\AnimationBehavior::getInstance_0());
                }
            }
        } catch (\Throwable $jxN87426) {
            $jcN87426 = \JR::caught($jxN87426);
            if (($jcN87426 is \java\lang\Exception)) {
                $e = $jcN87426;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->UPDATE, $e);
            } else {
                throw $jxN87426;
            }
        }
    }
    public function onEvent_1(dynamic $eventObject): void {
        \org\allbinary\logic\communication\log\ForcedLogUtil::log_2(\org\allbinary\logic\util\event\EventStrings::getInstance_0()->PERFORMANCE_MESSAGE, $this);
    }
    public function onDisplayChangeEvent_1(dynamic $displayChangeEvent): void {
        try {
            $this->loadProgressImages_0();
            $this->updateCurrent_0();
        } catch (\Throwable $jxN88108) {
            $jcN88108 = \JR::caught($jxN88108);
            if (($jcN88108 is \java\lang\Exception)) {
                $e = $jcN88108;
            $this->logUtil->putF_3((\JR::s($this->commonStrings->EXCEPTION_LABEL) . \JR::s(\org\allbinary\logic\java\exception\ExceptionUtil::getInstance_0()->getStackTrace_1($e))), $this, $this->canvasStrings->ON_DISPLAY_CHANGE_EVENT);
            $this->animation = \org\allbinary\animation\NullAnimationFactory::getFactoryInstance_0()->getInstance_1(0);
            } else {
                throw $jxN88108;
            }
        }
    }
    public function loadProgressImages_0(): void {
        try {
            $displayInfo = \org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0();
            $lastWidth = $displayInfo->getLastWidth_0();
            $lastHeight = $displayInfo->getLastHeight_0();
            if ($displayInfo->isPortraitWH_2($lastWidth, $lastHeight)) {
                $this->setImages_3(0, $lastWidth, $lastHeight);
            } else {
                $this->setImages_3(2, $lastWidth, $lastHeight);
            }
        } catch (\Throwable $jxN88395) {
            $jcN88395 = \JR::caught($jxN88395);
            if (($jcN88395 is \java\lang\IllegalArgumentException)) {
                $e = $jcN88395;
            $this->logUtil->putF_3(('IllegalArgumentException ' . \JR::s(\org\allbinary\logic\java\exception\ExceptionUtil::getInstance_0()->getStackTrace_1($e))), $this, 'loadProgressImages');
            $this->animation = \org\allbinary\animation\NullAnimationFactory::getFactoryInstance_0()->getInstance_1(0);
            } else if (($jcN88395 is \java\lang\Exception)) {
                $e = $jcN88395;
            $this->logUtil->putF_3((\JR::s($this->commonStrings->EXCEPTION_LABEL) . \JR::s(\org\allbinary\logic\java\exception\ExceptionUtil::getInstance_0()->getStackTrace_1($e))), $this, 'loadProgressImages');
            $this->animation = \org\allbinary\animation\NullAnimationFactory::getFactoryInstance_0()->getInstance_1(0);
            } else {
                throw $jxN88395;
            }
        }
    }
    public function isInitialized_0(): bool {
        if ((!\JR::same($this->midletActivity, \org\allbinary\AndroidUtil::$NULL_ACTIVITY))) {
            return true;
        } else {
            return false;
        }
    }
    public function start_0(): void {
        try {
            $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->START_METHOD_NAME);
            parent::start_0();
            $this->midletActivity->runOnUiThread_1($this->showTitleProgressBarRunnable);
        } catch (\Throwable $jxN89109) {
            $jcN89109 = \JR::caught($jxN89109);
            if (($jcN89109 is \java\lang\Exception)) {
                $e = $jcN89109;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->START_METHOD_NAME, $e);
            } else {
                throw $jxN89109;
            }
        }
    }
    public function end_0(): void {
        try {
            $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->END_METHOD_NAME);
            $this->midletActivity->runOnUiThread_1($this->dismissTitleProgressBarRunnable);
            parent::end_0();
        } catch (\Throwable $jxN89382) {
            $jcN89382 = \JR::caught($jxN89382);
            if (($jcN89382 is \java\lang\Exception)) {
                $e = $jcN89382;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->END_METHOD_NAME, $e);
            } else {
                throw $jxN89382;
            }
        }
    }
    public function addEarlyPortion_3(int $value, dynamic $text, int $index): void {
        try {
            $this->portion = $value;
            parent::addEarlyPortion_3($value, $text, $index);
            if ((!\JR::same($this->midletActivity, \org\allbinary\AndroidUtil::$NULL_ACTIVITY))) {
                $this->midletActivity->runOnUiThread_1($this->titleProgressDialogPortionSetProgressRunnable);
            }
        } catch (\Throwable $jxN89655) {
            $jcN89655 = \JR::caught($jxN89655);
            if (($jcN89655 is \java\lang\Exception)) {
                $e = $jcN89655;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->ADD_PORTION, $e);
            } else {
                throw $jxN89655;
            }
        }
    }
    public function addPortion_3(int $value, dynamic $text, int $index): void {
        try {
            $this->portion = $value;
            parent::addPortion_3($value, $text, $index);
            $this->midletActivity->runOnUiThread_1($this->titleProgressDialogPortionSetProgressRunnable);
        } catch (\Throwable $jxN90001) {
            $jcN90001 = \JR::caught($jxN90001);
            if (($jcN90001 is \java\lang\Exception)) {
                $e = $jcN90001;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->ADD_PORTION, $e);
            } else {
                throw $jxN90001;
            }
        }
    }
    public function addNormalPortion_2(int $value, dynamic $text): void {
        try {
            $this->portion = $value;
            parent::addNormalPortion_2($value, $text);
            $this->midletActivity->runOnUiThread_1($this->titleProgressDialogPortionSetProgressRunnable);
        } catch (\Throwable $jxN90304) {
            $jcN90304 = \JR::caught($jxN90304);
            if (($jcN90304 is \java\lang\Exception)) {
                $e = $jcN90304;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->ADD_PORTION, $e);
            } else {
                throw $jxN90304;
            }
        }
    }
    public function setValue_1(int $value): void {
        try {
            parent::setValue_1($value);
            $this->midletActivity->runOnUiThread_1($this->titleProgressDialogSetProgressRunnable);
        } catch (\Throwable $jxN90586) {
            $jcN90586 = \JR::caught($jxN90586);
            if (($jcN90586 is \java\lang\Exception)) {
                $e = $jcN90586;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'setValue', $e);
            } else {
                throw $jxN90586;
            }
        }
    }
    public function waitUntilDisplayed_0(): void {
    }
    public function setImages_3(int $index, int $lastWidth, int $lastHeight): void {
        $image = $this->image;
        if ((!\JR::same($image, \javax\microedition\lcdui\NullImage::$NULL_IMAGE))) {
            if (\org\allbinary\game\configuration\feature\Features::getInstance_0()->isFeature_1(\org\allbinary\game\configuration\feature\MainFeatureFactory::getInstance_0()->FULL_SCREEN)) {
                if ((\JR::same($this->IMAGE->a[$index], \javax\microedition\lcdui\NullImage::$NULL_IMAGE))) {
                    $this->IMAGE->a[$index] = \org\allbinary\media\image\ImageScaleUtil::getInstance_0()->createImage2_7(\org\allbinary\image\ImageCacheFactory::getInstance_0(), $image, \JR::f32($lastWidth), \JR::f32($image->getWidth_0()), \JR::f32(\JR::f32($lastHeight) - 20.0), \JR::f32($image->getHeight_0()), false);
                }
            } else {
                $nextIndex = \JR::i32($index + 1);
                if ((\JR::same($this->IMAGE->a[$nextIndex], \javax\microedition\lcdui\NullImage::$NULL_IMAGE))) {
                    $this->IMAGE->a[$nextIndex] = \org\allbinary\media\image\ImageScaleUtil::getInstance_0()->createImage2_7(\org\allbinary\image\ImageCacheFactory::getInstance_0(), $image, \JR::f32($lastWidth), \JR::f32($image->getWidth_0()), \JR::f32(\JR::f32($lastHeight) - 28.0), \JR::f32($image->getHeight_0()), false);
                }
            }
        }
    }
    public function initOpenGL_1(dynamic $graphics): void {
        $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->INIT);
        $this->image = \org\allbinary\image\GameFeatureImageCacheFactory::getInstance_0()->getWithKey_1(self::$RESOURCE);
        $preResourceImageUtil = \org\allbinary\image\PreResourceImageUtil::getInstance_0();
        $size = \JR::alen($this->IMAGE);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            if ((!\JR::same($this->IMAGE->a[$index], \javax\microedition\lcdui\NullImage::$NULL_IMAGE))) {
                $this->IMAGE->a[$index] = $preResourceImageUtil->encapsulate_1($this->IMAGE->a[$index]);
            }
        }
        $this->updateCurrent_0();
    }
    public function update_1(dynamic $graphics): void {
        $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->UPDATE);
        $this->initOpenGL_1($graphics);
        $this->image = \org\allbinary\image\GameFeatureImageCacheFactory::getInstance_0()->getWithKey_1(self::$RESOURCE);
        $preResourceImageUtil = \org\allbinary\image\PreResourceImageUtil::getInstance_0();
        $size = \JR::alen($this->IMAGE);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            if ((!\JR::same($this->IMAGE->a[$index], \javax\microedition\lcdui\NullImage::$NULL_IMAGE))) {
                $preResourceImageUtil->update_2($graphics, $this->IMAGE->a[$index]);
            }
        }
    }
    public function getImage_1(int $index): dynamic {
        $image = \javax\microedition\lcdui\NullImage::$NULL_IMAGE;
        if (\org\allbinary\game\configuration\feature\Features::getInstance_0()->isFeature_1(\org\allbinary\game\configuration\feature\MainFeatureFactory::getInstance_0()->FULL_SCREEN)) {
            $image = $this->IMAGE->a[$index];
        } else {
            $image = $this->IMAGE->a[\JR::i32($index + 1)];
        }
        return $image;
    }
    public function paint2_1(dynamic $graphics): void {
        try {
            $this->animation->paintXY_3($graphics, 0, 20);
            parent::paint2_1($graphics);
        } catch (\Throwable $jxN92818) {
            $jcN92818 = \JR::caught($jxN92818);
            if (($jcN92818 is \java\lang\Exception)) {
                $e = $jcN92818;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->canvasStrings->PAINT, $e);
            } else {
                throw $jxN92818;
            }
        }
    }
    public static function setBackgroundResource_1(int $background): void {
        self::$background = $background;
    }
    public function setBackground_1(bool $background): void {
        parent::setBackground_1($background);
        $this->updateCurrent_0();
    }
    public function setPortion_1(int $portion): void {
        $this->portion = $portion;
    }
    public function getPortion_0(): int {
        return $this->portion;
    }
}

<<__DynamicallyCallable>>
function jclinit_AndroidBasicTitleProgressBar(): void {
    \org\allbinary\graphics\canvas\transition\progress\AndroidBasicTitleProgressBar::jclinit();
}

