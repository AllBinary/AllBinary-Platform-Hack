// Generated Code Do Not Modify
namespace org\allbinary\graphics\canvas\transition\progress;

class LazyProgressCanvas extends \org\allbinary\graphics\canvas\transition\progress\ProgressCanvas {
    public static bool $jci_LazyProgressCanvas = false;

    public static function jclinit(): void {
        if (self::$jci_LazyProgressCanvas) {
            return;
        }
        self::$jci_LazyProgressCanvas = true;
    }

    public function initFields_LazyProgressCanvas(): this {
        return $this;
    }
    public function jinit_LazyProgressCanvas_3(dynamic $title, dynamic $backgroundBasicColor, dynamic $foregroundBasicColor): this {
        $this->jinit_ProgressCanvas_3($title, $backgroundBasicColor, $foregroundBasicColor);
        $this->initFields_LazyProgressCanvas();
        return $this;
    }
    public function start_0(): void {
        parent::start_0();
        $this->hasPainted = false;
    }
    public function end_0(): void {
        try {
            $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->END_METHOD_NAME);
            $this->endActual_0();
            $this->paintable = $this->GAUGE_PAINTABLE;
            \org\allbinary\image\ImageCacheFactory::getInstance_0()->runTask_0();
            \org\allbinary\image\ImageCacheFactory::getInstance_0()->progressEnded_0();
        } catch (\Throwable $jxN79028) {
            $jcN79028 = \JR::caught($jxN79028);
            if (($jcN79028 is \java\lang\Exception)) {
                $e = $jcN79028;
            $this->logUtil->putF_3($this->commonStrings->EXCEPTION, $this, $this->commonStrings->END_METHOD_NAME);
            } else {
                throw $jxN79028;
            }
        }
    }
    public function inGame_0(): void {
        $this->inGameProcessor = \org\allbinary\canvas\Processor::getInstance_0();
    }
    public function endFromInitialLazyLoadingComplete_0(): void {
        parent::endFromInitialLazyLoadingComplete_0();
        $this->paintable = \org\allbinary\graphics\paint\NullPaintable::getInstance_0();
    }
    public function endIfPaintedSinceStart_0(): void {
        if (((\JR::same($this->paintable, $this->GAUGE_PAINTABLE)) && $this->hasPainted)) {
            $this->endFromInitialLazyLoadingComplete_0();
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_LazyProgressCanvas(): void {
    \org\allbinary\graphics\canvas\transition\progress\LazyProgressCanvas::jclinit();
}

