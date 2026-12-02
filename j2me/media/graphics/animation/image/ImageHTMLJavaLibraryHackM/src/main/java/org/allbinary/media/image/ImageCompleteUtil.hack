// Generated Code Do Not Modify
namespace org\allbinary\media\image;

class ImageCompleteUtil extends \java\lang\Object_ {
    public dynamic $timeDelayHelper = null;
    public dynamic $allTimeDelayHelper = null;
    public static bool $jci_ImageCompleteUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ImageCompleteUtil) {
            return;
        }
        self::$jci_ImageCompleteUtil = true;
        self::$instance = (new \org\allbinary\media\image\ImageCompleteUtil())->jinit_ImageCompleteUtil_0();
    }

    public function initFields_ImageCompleteUtil(): this {
        $this->timeDelayHelper = (new \org\allbinary\time\TimeDelayHelper())->jinit_TimeDelayHelper_1(18000);
        $this->allTimeDelayHelper = (new \org\allbinary\time\TimeDelayHelper())->jinit_TimeDelayHelper_1(120000);
        return $this;
    }

    public function jinit_ImageCompleteUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ImageCompleteUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function waitForImage_2(dynamic $image, dynamic $name): void {
        $this->timeDelayHelper->setStartTime_0();
        $this->waitForATime_3($image, $name, $this->timeDelayHelper);
    }
    public function isReady_3(dynamic $image, dynamic $name, dynamic $timeDelayHelper): bool {
        $playnImage = $image;
        if (((!$playnImage->getImage_0()->isReady_0()) && (\JR::arith('PLUS', $playnImage->getImage_0()->width_0(), $playnImage->getImage_0()->height_0()) == 0))) {
            if ($timeDelayHelper->isTime_0()) {
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ' . \JR::s($name))));
            }
            return false;
        }
        return true;
    }
    public function waitForATime_3(dynamic $image, dynamic $name, dynamic $timeDelayHelper): void {
        $playnImage = $image;
        while (((!$playnImage->getImage_0()->isReady_0()) && (\JR::arith('PLUS', $playnImage->getImage_0()->width_0(), $playnImage->getImage_0()->height_0()) == 0))) {
            if ($timeDelayHelper->isTime_0()) {
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ' . \JR::s($name))));
            }
        }
    }
    public function waitForAll_0(): void {
        $this->allTimeDelayHelper->setStartTime_0();
        $hashtable = \org\allbinary\image\GameFeatureImageCacheFactory::getInstance_0()->getHashtable_0();
        $objectArray = \org\allbinary\util\HashtableUtil::getInstance_0()->getKeysAsArray_1($hashtable);
        $size = \JR::alen($objectArray);
        \org\allbinary\logic\communication\log\PreLogUtil::put_3(('Total: ' . ($size)), $this, 'waitForAll');
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $this->waitForATime_3($hashtable->get_1($objectArray->a[$index]), $objectArray->a[$index], $this->allTimeDelayHelper);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageCompleteUtil(): void {
    \org\allbinary\media\image\ImageCompleteUtil::jclinit();
}

