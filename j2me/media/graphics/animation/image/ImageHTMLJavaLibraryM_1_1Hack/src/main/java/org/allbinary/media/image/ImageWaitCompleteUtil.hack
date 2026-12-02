// Generated Code Do Not Modify
namespace org\allbinary\media\image;

class ImageWaitCompleteUtil extends \org\allbinary\media\image\ImageCompleteUtil {
    public dynamic $logUtil = null;
    public dynamic $timeDelayHelper = null;
    public dynamic $allTimeDelayHelper = null;
    public static bool $jci_ImageWaitCompleteUtil = false;

    public static function jclinit(): void {
        if (self::$jci_ImageWaitCompleteUtil) {
            return;
        }
        self::$jci_ImageWaitCompleteUtil = true;
    }

    public function initFields_ImageWaitCompleteUtil(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->timeDelayHelper = (new \org\allbinary\time\TimeDelayHelper())->jinit_TimeDelayHelper_1(18000);
        $this->allTimeDelayHelper = (new \org\allbinary\time\TimeDelayHelper())->jinit_TimeDelayHelper_1(120000);
        return $this;
    }
    public function jinit_ImageWaitCompleteUtil_0(): this {
        $this->jinit_ImageCompleteUtil_0();
        $this->initFields_ImageWaitCompleteUtil();
        return $this;
    }
    public function waitForImage_2(dynamic $image, dynamic $name): void {
        $this->timeDelayHelper->setStartTimeTNT_0();
        $this->waitForATime_3($image, $name, $this->timeDelayHelper);
    }
    public function handleTimeout_1(dynamic $name): void {
        if ($this->timeDelayHelper->isTimeTNT_0()) {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ' . \JR::s($name))));
        }
    }
    public function waitForATime_3(dynamic $image, dynamic $name, dynamic $timeDelayHelper): void {
        $playnImage = $image;
        $playnCoreImage = $playnImage->getImage_0();
        while (((!$playnCoreImage->isReady_0()) || (\JR::arith('PLUS', $playnCoreImage->width_0(), $playnCoreImage->height_0()) <= 0))) {
            if ($timeDelayHelper->isTimeTNT_0()) {
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ' . \JR::s($name))));
            }
        }
        if ((!$image->isReady_0())) {
            $image->init_1($image->getImage_0());
        }
    }
    public function waitForAll_0(): void {
        $this->allTimeDelayHelper->setStartTimeTNT_0();
        $hashtable = \org\allbinary\image\GameFeatureImageCacheFactory::getInstance_0()->getHashtableP_0();
        $objectArray = \org\allbinary\util\HashtableUtil::getInstance_0()->getKeysAsArray_1($hashtable);
        $size = \JR::alen($objectArray);
        \org\allbinary\logic\communication\log\PreLogUtil::put_3(('Image Total: ' . ($size)), $this, 'waitForAll');
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $this->waitForATime_3($hashtable->get_1($objectArray->a[$index]), $objectArray->a[$index], $this->allTimeDelayHelper);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageWaitCompleteUtil(): void {
    \org\allbinary\media\image\ImageWaitCompleteUtil::jclinit();
}

