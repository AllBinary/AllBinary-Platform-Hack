// Generated Code Do Not Modify
namespace org\allbinary\business\advertisement;

class Advertisements extends \java\lang\Object_ {
    public dynamic $bannerList = null;
    public dynamic $pageList = null;
    public dynamic $myRandomFactory = null;
    public static bool $jci_Advertisements = false;

    public static function jclinit(): void {
        if (self::$jci_Advertisements) {
            return;
        }
        self::$jci_Advertisements = true;
    }

    public function initFields_Advertisements(): this {
        $this->bannerList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->pageList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->myRandomFactory = \org\allbinary\game\rand\MyRandomFactory::getInstance_0();
        return $this;
    }

    public function jinit_Advertisements_0(): this {
        $this->jinit_Object_0();
        $this->initFields_Advertisements();
        return $this;
    }
    public function addPage_1(dynamic $advertisementProcessorInterface): void {
        if ((!$this->pageList->contains_1($advertisementProcessorInterface))) {
            $this->pageList->add_1($advertisementProcessorInterface);
        }
    }
    public function startRandomPage_0(): void {
        $size = $this->pageList->size_0();
        if (($size > 0)) {
            $random = $this->myRandomFactory->getAbsoluteNextInt_1($size);
            $advertisementProcessorInterface = $this->pageList->objectArray->a[$random];
            $advertisementProcessorInterface->start_0();
        }
    }
    public function processRandomPage_0(): void {
        if (\org\allbinary\logic\system\security\licensing\LockedUtil::getInstance_0()->isLocked_0()) {
            $size = $this->pageList->size_0();
            if (($size > 0)) {
                $random = $this->myRandomFactory->getAbsoluteNextInt_1($size);
                $advertisementProcessorInterface = $this->pageList->objectArray->a[$random];
                $advertisementProcessorInterface->process_0();
            }
        }
    }
    public function stopAllPage_0(): void {
        $index = $this->pageList->size_0();
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $advertisementProcessorInterface = $this->pageList->objectArray->a[$index];
            $advertisementProcessorInterface->stop_0();
        }
    }
    public function addBanner_1(dynamic $advertisementProcessorInterface): void {
        if ((!$this->bannerList->contains_1($advertisementProcessorInterface))) {
            $this->bannerList->add_1($advertisementProcessorInterface);
        }
    }
    public function startAll_0(): void {
        $index = $this->bannerList->size_0();
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $advertisementProcessorInterface = $this->bannerList->objectArray->a[$index];
            $advertisementProcessorInterface->start_0();
        }
    }
    public function stopAllBanner_0(): void {
        $index = $this->bannerList->size_0();
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $advertisementProcessorInterface = $this->bannerList->objectArray->a[$index];
            $advertisementProcessorInterface->stop_0();
        }
    }
    public function getBanner_1(int $index): dynamic {
        $advertisementProcessorInterface = $this->bannerList->objectArray->a[$index];
        return $advertisementProcessorInterface;
    }
    public function stopAll_0(): void {
        $this->stopAllBanner_0();
        $this->stopAllPage_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_Advertisements(): void {
    \org\allbinary\business\advertisement\Advertisements::jclinit();
}

