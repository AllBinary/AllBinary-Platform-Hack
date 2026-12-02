// Generated Code Do Not Modify
namespace org\allbinary\media\image;

class ImageCompleteUtil extends \java\lang\Object_ {
    public dynamic $ISREADY = null;
    public dynamic $COMPLETE = null;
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
        $this->ISREADY = 'isReady';
        $this->COMPLETE = 'Image loading complete for: ';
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
    }
    public function isReady_3(dynamic $image, dynamic $name, dynamic $timeDelayHelper): bool {
        $playnImage = $image;
        $playnCoreImage = $playnImage->getImage_0();
        if (((!$playnCoreImage->isReady_0()) || (\JR::arith('PLUS', $playnCoreImage->width_0(), $playnCoreImage->height_0()) <= 0))) {
            $this->handleTimeout_1($name);
            return false;
        }
        if ((!$image->isReady_0())) {
            $image->init_1($image->getImage_0());
            if ((!$image->isReady_0())) {
                \org\allbinary\logic\communication\log\PreLogUtil::put_3(('Waiting for Not Ready Image: ' . \JR::s($image->getName_0())), $this, $this->ISREADY);
            }
        }
        $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        \org\allbinary\logic\communication\log\PreLogUtil::put_3((\JR::s($this->COMPLETE) . \JR::s($image->getName_0())), $this, $commonStrings->SUCCESS);
        return true;
    }
    public function handleTimeout_1(dynamic $name): void {
    }
    public function waitForAll_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageCompleteUtil(): void {
    \org\allbinary\media\image\ImageCompleteUtil::jclinit();
}

