// Generated Code Do Not Modify
namespace org\allbinary\game\layer\pickup;

class IconLayer extends \org\allbinary\layer\AllBinaryLayer {
    public dynamic $animationInterface = null;
    public static bool $jci_IconLayer = false;
    public static dynamic $NULL_ICON_LAYER = null;

    public static function jclinit(): void {
        if (self::$jci_IconLayer) {
            return;
        }
        self::$jci_IconLayer = true;
        self::$NULL_ICON_LAYER = (new \org\allbinary\game\layer\pickup\IconLayer())->jinit_IconLayer_3(\org\allbinary\animation\NullAnimationFactory::getFactoryInstance_0()->getInstance_1(0), 0, 0);
    }

    public function initFields_IconLayer(): this {
        return $this;
    }
    public function jinit_IconLayer_3(dynamic $animationInterface, int $width, int $height): this {
        $this->jinit_AllBinaryLayer_3(\org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING, (new \org\allbinary\graphics\Rectangle())->jinit_Rectangle_3(\org\allbinary\graphics\PointFactory::getInstance_0()->ZERO_ZERO, $width, $height), \org\allbinary\view\ViewPosition::getInstanceD_0());
        $this->initFields_IconLayer();
        $this->animationInterface = $animationInterface;
        return $this;
    }
    public function paint_1(dynamic $graphics): void {
        $this->animationInterface->paintXY_3($graphics, $this->x, $this->y);
    }
    public function paintThreed_1(dynamic $graphics): void {
        $this->animationInterface->paintThreedXYZ_4($graphics, $this->x, $this->y, $this->z);
    }
    public function getAnimationInterface_0(): dynamic {
        return $this->animationInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_IconLayer(): void {
    \org\allbinary\game\layer\pickup\IconLayer::jclinit();
}

