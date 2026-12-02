// Generated Code Do Not Modify
namespace org\allbinary\game\ag\layer\pickup\points;

class PointsLayer extends \org\allbinary\layer\AllBinaryLayer {
    public int $points = 0;
    public static bool $jci_PointsLayer = false;

    public static function jclinit(): void {
        if (self::$jci_PointsLayer) {
            return;
        }
        self::$jci_PointsLayer = true;
    }

    public function initFields_PointsLayer(): this {
        return $this;
    }
    public function jinit_PointsLayer_1(int $points): this {
        $this->jinit_AllBinaryLayer_3(\org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING, (new \org\allbinary\graphics\Rectangle())->jinit_Rectangle_3(\org\allbinary\graphics\PointFactory::getInstance_0()->ZERO_ZERO, 0, 0), \org\allbinary\view\ViewPosition::getInstanceD_0());
        $this->initFields_PointsLayer();
        $this->points = $points;
        return $this;
    }
    public function paint_1(dynamic $graphics): void {
    }
    public function visit_1(dynamic $scoreableInterface): void {
        $scoreableInterface->addPoints_1($this->points);
    }
}

<<__DynamicallyCallable>>
function jclinit_PointsLayer(): void {
    \org\allbinary\game\ag\layer\pickup\points\PointsLayer::jclinit();
}

