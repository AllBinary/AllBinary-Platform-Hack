// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class AllBinaryGameLayer extends \org\allbinary\layer\AllBinaryLayer implements \org\allbinary\view\event\ViewPositionEventListenerInterface, \org\allbinary\image\opengles\OpenGLSurfaceChangedInterface {
    public dynamic $commonStrings = null;
    public dynamic $basicSetColorUtil = null;
    public dynamic $RED = null;
    public dynamic $paintable = null;
    public dynamic $gameKeyEventList = null;
    public static bool $jci_AllBinaryGameLayer = false;

    public static function jclinit(): void {
        if (self::$jci_AllBinaryGameLayer) {
            return;
        }
        self::$jci_AllBinaryGameLayer = true;
    }

    public function initFields_AllBinaryGameLayer(): this {
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->basicSetColorUtil = \org\allbinary\graphics\color\BasicColorSetUtil::getInstance_0();
        $this->RED = \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->RED;
        $this->paintable = \org\allbinary\game\layer\AllBinaryGameLayer::createPaintable_0();
        $this->gameKeyEventList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public static function createPaintable_0(): dynamic {
        if (\org\allbinary\game\layer\SWTUtil::$isSWT) {
            return (new \org\allbinary\game\layer\SWTBlackPaintable())->jinit_SWTBlackPaintable_0();
        }
        return \org\allbinary\graphics\paint\NullPaintable::getInstance_0();
    }
    public function jinit_AllBinaryGameLayer_3(dynamic $name, dynamic $layerInfo, dynamic $viewPosition): this {
        $this->jinit_AllBinaryLayer_3($name, $layerInfo, $viewPosition);
        $this->initFields_AllBinaryGameLayer();
        return $this;
    }
    public function set_1(dynamic $gl): void {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($this->commonStrings->NOT_IMPLEMENTED));
    }
    public function move_0(): void {
    }
    public function getGameKeyEventList_0(): dynamic {
        return $this->gameKeyEventList;
    }
    public function processInput_1(dynamic $allBinaryLayerManager): void {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($this->commonStrings->NOT_IMPLEMENTED));
    }
    public function processTick_1(dynamic $allBinaryLayerManager): void {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($this->commonStrings->NOT_IMPLEMENTED));
    }
    public function onEvent_1(dynamic $eventObject): void {
        \org\allbinary\logic\communication\log\ForcedLogUtil::log_2(\org\allbinary\logic\util\event\EventStrings::getInstance_0()->PERFORMANCE_MESSAGE, $this);
    }
    public function onViewPositionChangeEvent_0(): void {
        $this->onChangeEvent_1($this->viewPositionEvent);
    }
    public function onChangeEvent_1(dynamic $layerManagerEvent): void {
        if (\org\allbinary\game\layer\GameLayerUtil::isOnScreen_1($this)) {
            $this->setVisible_1(true);
        } else {
            $this->setVisible_1(false);
        }
    }
    public function paintFirst_1(dynamic $graphics): void {
        $this->paintable->paint_1($graphics);
    }
    public function paintDebug_1(dynamic $graphics): void {
        $viewPosition = $this->getViewPosition_0();
        $viewX = $viewPosition->getX_0();
        $viewY = $viewPosition->getY_0();
        $this->basicSetColorUtil->setBasicColorP_2($graphics, $this->RED);
        $graphics->drawRect_4($viewX, $viewY, $this->getWidth_0(), $this->getHeight_0());
    }
    public function setWidth_1(int $width): void {
        parent::setLayerWidth_1($width);
        $this->setHalfWidth_1(\JR::shr($width, 1));
    }
    public function setHeight_1(int $height): void {
        parent::setLayerHeight_1($height);
        $this->setHalfHeight_1(\JR::shr($height, 1));
    }
}

<<__DynamicallyCallable>>
function jclinit_AllBinaryGameLayer(): void {
    \org\allbinary\game\layer\AllBinaryGameLayer::jclinit();
}

