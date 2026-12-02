// Generated Code Do Not Modify
namespace org\allbinary\media;

class DisplaysUtil extends \java\lang\Object_ {
    public static bool $jci_DisplaysUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_DisplaysUtil) {
            return;
        }
        self::$jci_DisplaysUtil = true;
        self::$instance = (new \org\allbinary\media\DisplaysUtil())->jinit_DisplaysUtil_0();
    }

    public function initFields_DisplaysUtil(): this {
        return $this;
    }

    public function jinit_DisplaysUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DisplaysUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getPrimaryScreenSize_0(): dynamic {
        $dimension = \java\awt\Toolkit::getDefaultToolkit_0()->getScreenSize_0();
        return (new \org\allbinary\graphics\Rectangle())->jinit_Rectangle_3(\org\allbinary\graphics\PointFactory::getInstance_0()->ZERO_ZERO, $dimension->width, $dimension->height);
    }
    public function getScreenSizesAsRectangleArray_0(): dynamic {
        $graphicsEnvironment = \java\awt\GraphicsEnvironment::getLocalGraphicsEnvironment_0();
        $graphicsDeviceArray = $graphicsEnvironment->getScreenDevices_0();
        $graphicsDevice = \JR::nul();
        $displayMode = \JR::nul();
        $rectangle = \JR::nul();
        $size = \JR::alen($graphicsDeviceArray);
        $rectangleArray = \JR::newArray($size, null);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $graphicsDevice = $graphicsDeviceArray->a[$index];
            $displayMode = $graphicsDevice->getDisplayMode_0();
            $rectangle = (new \org\allbinary\graphics\Rectangle())->jinit_Rectangle_3(\org\allbinary\graphics\PointFactory::getInstance_0()->ZERO_ZERO, $displayMode->getWidth_0(), $displayMode->getHeight_0());
            $rectangleArray->a[$index] = $rectangle;
        }
        return $rectangleArray;
    }
}

<<__DynamicallyCallable>>
function jclinit_DisplaysUtil(): void {
    \org\allbinary\media\DisplaysUtil::jclinit();
}

