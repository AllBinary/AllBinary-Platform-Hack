// Generated Code Do Not Modify
namespace org\allbinary\thread;

class ConcurrentImageLoadingProcessor extends \org\allbinary\thread\BaseImageLoadingProcessor {
    public dynamic $logUtil = null;
    public dynamic $runnable = null;
    public static bool $jci_ConcurrentImageLoadingProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_ConcurrentImageLoadingProcessor) {
            return;
        }
        self::$jci_ConcurrentImageLoadingProcessor = true;
    }

    public function initFields_ConcurrentImageLoadingProcessor(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_ConcurrentImageLoadingProcessor_1(dynamic $imageCache): this {
        $this->jinit_BaseImageLoadingProcessor_0();
        $this->initFields_ConcurrentImageLoadingProcessor();
        $this->runnable = (new \org\allbinary\thread\ConcurrentImageLoadingProcessor_ImageCacheRunnable())->jinit_ConcurrentImageLoadingProcessor_ImageCacheRunnable_1($this, $imageCache);
        return $this;
    }
    public function runTask_0(): void {
        if ((!$this->runnable->isRunning_0())) {
            \org\allbinary\thread\ImageThreadPool::getInstance_0()->runTask_1($this->runnable);
        }
    }
}

class ConcurrentImageLoadingProcessor_ImageCacheRunnable extends \org\allbinary\thread\ABRunnable {
    public dynamic $jouter = null;
    public dynamic $imageCache = null;
    public static bool $jci_ConcurrentImageLoadingProcessor_ImageCacheRunnable = false;

    public static function jclinit(): void {
        if (self::$jci_ConcurrentImageLoadingProcessor_ImageCacheRunnable) {
            return;
        }
        self::$jci_ConcurrentImageLoadingProcessor_ImageCacheRunnable = true;
    }

    public function initFields_ConcurrentImageLoadingProcessor_ImageCacheRunnable(): this {
        return $this;
    }
        public function jinit_ConcurrentImageLoadingProcessor_ImageCacheRunnable_1(dynamic $jouter, dynamic $imageCache): this {
            $this->jouter = $jouter;
            $this->jinit_ABRunnable_0();
            $this->initFields_ConcurrentImageLoadingProcessor_ImageCacheRunnable();
            $this->imageCache = $imageCache;
            return $this;
        }
        public function run_0(): void {
            $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
            try {
                $this->setRunning_1(true);
                $this->imageCache->waitForLoadNow_0();
                $this->imageCache->loadImages_0();
                $this->imageCache->loadRemainingAnimations_0();
                $this->setRunning_1(false);
                $progressCanvas = \org\allbinary\graphics\canvas\transition\progress\ProgressCanvasFactory::getInstance_0();
                if ((!$progressCanvas->inProgress)) {
                    $progressCanvas->endFromInitialLazyLoadingComplete_0();
                }
            } catch (\Throwable $jxN81674) {
                $jcN81674 = \JR::caught($jxN81674);
                if (($jcN81674 is \java\lang\Exception)) {
                    $e = $jcN81674;
                $this->setRunning_1(false);
                $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                $logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->RUN, $e);
                } else {
                    throw $jxN81674;
                }
            }
        }
}

<<__DynamicallyCallable>>
function jclinit_ConcurrentImageLoadingProcessor(): void {
    \org\allbinary\thread\ConcurrentImageLoadingProcessor::jclinit();
    \org\allbinary\thread\ConcurrentImageLoadingProcessor_ImageCacheRunnable::jclinit();
}

