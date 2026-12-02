// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class BufferedGameCanvasPaintHelper extends \org\allbinary\graphics\paint\ProcessPaintable {
    public dynamic $gameCanvas = null;
    public dynamic $offScreenImage = null;
    public dynamic $previousImage = null;
    public dynamic $circularIndexUtil = null;
    public dynamic $drawCircularIndexUtil = null;
    public int $anchor = 0;
    public static bool $jci_BufferedGameCanvasPaintHelper = false;
    public static int $MAX_IMAGES = 4;

    public static function jclinit(): void {
        if (self::$jci_BufferedGameCanvasPaintHelper) {
            return;
        }
        self::$jci_BufferedGameCanvasPaintHelper = true;
    }

    public function initFields_BufferedGameCanvasPaintHelper(): this {
        $this->gameCanvas = \javax\microedition\lcdui\NullCanvas::$NULL_CANVAS;
        $this->offScreenImage = \JR::newArray(self::$MAX_IMAGES, null);
        $this->previousImage = \javax\microedition\lcdui\NullImage::$NULL_IMAGE;
        $this->circularIndexUtil = \org\allbinary\util\CircularIndexUtil::createInstance_1(self::$MAX_IMAGES);
        $this->drawCircularIndexUtil = \org\allbinary\util\CircularIndexUtil::createInstanceAt_2(\JR::i32(self::$MAX_IMAGES - 1), self::$MAX_IMAGES);
        $this->anchor = \org\allbinary\graphics\Anchor::$TOP_LEFT;
        return $this;
    }
    public function jinit_BufferedGameCanvasPaintHelper_1(dynamic $gameCanvas): this {
        $this->jinit_ProcessPaintable_0();
        $this->initFields_BufferedGameCanvasPaintHelper();
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('No Longer Used'));
        return $this;
    }
    public function process_0(): void {
        $myCanvas = ($this->gameCanvas);
        $myCanvas->draw_1($this->offScreenImage->a[$this->circularIndexUtil->getIndex_0()]->getGraphics_0());
        $this->circularIndexUtil->next_0();
        $this->drawCircularIndexUtil->next_0();
    }
    public function paint_1(dynamic $graphics): void {
        $this->previousImage = $this->offScreenImage->a[$this->drawCircularIndexUtil->getIndex_0()];
        $graphics->drawImage_4($this->previousImage, 0, 0, $this->anchor);
    }
}

<<__DynamicallyCallable>>
function jclinit_BufferedGameCanvasPaintHelper(): void {
    \org\allbinary\game\displayable\canvas\BufferedGameCanvasPaintHelper::jclinit();
}

