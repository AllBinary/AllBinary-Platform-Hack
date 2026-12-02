// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class PreGameSelectorPaintable extends \org\allbinary\graphics\paint\InitUpdatePaintable {
    public dynamic $title = null;
    public dynamic $canvasDrawLineString = null;
    public dynamic $preGameScrollSelectionForm = null;
    public static bool $jci_PreGameSelectorPaintable = false;

    public static function jclinit(): void {
        if (self::$jci_PreGameSelectorPaintable) {
            return;
        }
        self::$jci_PreGameSelectorPaintable = true;
    }

    public function initFields_PreGameSelectorPaintable(): this {
        return $this;
    }
    public function jinit_PreGameSelectorPaintable_2(dynamic $title, dynamic $preGameScrollSelectionForm): this {
        $this->jinit_InitUpdatePaintable_0();
        $this->initFields_PreGameSelectorPaintable();
        $this->title = $title;
        $displayInfo = \org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0();
        $this->canvasDrawLineString = (new \org\allbinary\graphics\draw\CanvasDrawLineString())->jinit_CanvasDrawLineString_2($displayInfo->getLastHalfWidth_0(), 0);
        $this->preGameScrollSelectionForm = $preGameScrollSelectionForm;
        return $this;
    }
    public function update_0(): void {
        $displayInfo = \org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0();
        $this->canvasDrawLineString = (new \org\allbinary\graphics\draw\CanvasDrawLineString())->jinit_CanvasDrawLineString_2($displayInfo->getLastHalfWidth_0(), 0);
    }
    public function paint_1(dynamic $graphics): void {
        $graphics->setColor_1(\JV::intValue_0(\org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->WHITE));
        $this->canvasDrawLineString->paint_3($graphics, $this->title, 0);
        $this->getPreGameSelectionForm_0()->paint_1($graphics);
    }
    public function getPreGameSelectionForm_0(): dynamic {
        return $this->preGameScrollSelectionForm;
    }
}

<<__DynamicallyCallable>>
function jclinit_PreGameSelectorPaintable(): void {
    \org\allbinary\game\displayable\canvas\PreGameSelectorPaintable::jclinit();
}

