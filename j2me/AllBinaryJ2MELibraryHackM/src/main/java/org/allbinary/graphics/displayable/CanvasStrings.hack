// Generated Code Do Not Modify
namespace org\allbinary\graphics\displayable;

class CanvasStrings extends \java\lang\Object_ {
    public dynamic $CONSTRUCTOR = null;
    public dynamic $PAUSE = null;
    public dynamic $UN_PAUSE = null;
    public dynamic $SET_FULL_SCREEN_MODE = null;
    public dynamic $SIZE_CHANGED = null;
    public dynamic $SCALED_IMAGES = null;
    public dynamic $PAINT = null;
    public dynamic $ON_DISPLAY_CHANGE_EVENT = null;
    public dynamic $UPDATE_MEASUREMENT = null;
    public dynamic $FD_WIDTH = null;
    public dynamic $FD_HEIGHT = null;
    public dynamic $EMPTY_CHILD_NAME_LIST = null;
    public dynamic $ABOUT = null;
    public dynamic $OPTIONS = null;
    public dynamic $FONT_ATLAS = null;
    public dynamic $OBJ_MODEL = null;
    public dynamic $MD2_MODEL = null;
    public dynamic $_PNG = null;
    public static bool $jci_CanvasStrings = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_CanvasStrings) {
            return;
        }
        self::$jci_CanvasStrings = true;
        self::$instance = (new \org\allbinary\graphics\displayable\CanvasStrings())->jinit_CanvasStrings_0();
    }

    public function initFields_CanvasStrings(): this {
        $this->CONSTRUCTOR = 'MyCanvas::MyCanvas';
        $this->PAUSE = 'MyCanvas::pause';
        $this->UN_PAUSE = 'MyCanvas::unPause';
        $this->SET_FULL_SCREEN_MODE = 'setFullScreenMode';
        $this->SIZE_CHANGED = 'sizeChanged';
        $this->SCALED_IMAGES = 'scaledImages';
        $this->PAINT = 'paint';
        $this->ON_DISPLAY_CHANGE_EVENT = 'onDisplayChangeEvent';
        $this->UPDATE_MEASUREMENT = 'updateMeasurement';
        $this->FD_WIDTH = ' font/display width: ';
        $this->FD_HEIGHT = ' font/display height: ';
        $this->EMPTY_CHILD_NAME_LIST = \org\allbinary\util\BasicArrayListUtil::getInstance_0()->getImmutableInstance_0();
        $this->ABOUT = 'About';
        $this->OPTIONS = 'Options';
        $this->FONT_ATLAS = '/font.png';
        $this->OBJ_MODEL = '_obj';
        $this->MD2_MODEL = '_md2';
        $this->_PNG = '.png';
        return $this;
    }

    public function jinit_CanvasStrings_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CanvasStrings();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_CanvasStrings(): void {
    \org\allbinary\graphics\displayable\CanvasStrings::jclinit();
}

