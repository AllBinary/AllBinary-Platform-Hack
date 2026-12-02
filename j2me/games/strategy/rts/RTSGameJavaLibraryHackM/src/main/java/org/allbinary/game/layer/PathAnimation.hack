// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class PathAnimation extends \org\allbinary\animation\Animation {
    public dynamic $logUtil = null;
    public dynamic $linePathAnimation = null;
    public dynamic $pathFindingLayer = null;
    public dynamic $allBinaryGameLayerManagerP = null;
    public dynamic $startColor = null;
    public dynamic $middleColor = null;
    public dynamic $endColor = null;
    public static bool $jci_PathAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_PathAnimation) {
            return;
        }
        self::$jci_PathAnimation = true;
    }

    public function initFields_PathAnimation(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->allBinaryGameLayerManagerP = \org\allbinary\game\layer\AllBinaryGameLayerManager::getNullInstance_0();
        $this->startColor = \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->RED;
        $this->middleColor = \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->BLUE;
        $this->endColor = \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->GREEN;
        return $this;
    }
    public function jinit_PathAnimation_2(dynamic $pathFindingLayer, dynamic $linePathAnimation): this {
        $this->jinit_Animation_0();
        $this->initFields_PathAnimation();
        $this->pathFindingLayer = $pathFindingLayer;
        $this->linePathAnimation = $linePathAnimation;
        return $this;
    }
    public function setAllBinaryGameLayerManager_1(dynamic $allBinaryGameLayerManager): void {
        $this->allBinaryGameLayerManagerP = $allBinaryGameLayerManager;
    }
    public function nextFrame_0(): void {
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        try {
            $waypointBehaviorBase = $this->pathFindingLayer->getWaypointBehavior_0();
            if (($waypointBehaviorBase !== null)) {
                $geographicMapCellHistory = $waypointBehaviorBase->getCurrentGeographicMapCellHistory_0();
                $list = $geographicMapCellHistory->getTracked_0();
                $size = $list->size_0();
                if (($size > 0)) {
                    $geographicMapCompositeInterface = $this->allBinaryGameLayerManagerP;
                    $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface_0()->a[0];
                    $tiledLayer = $geographicMapInterface->getAllBinaryTiledLayer_0();
                    $geographicMapCellPosition = \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                    $nextPoint = \JR::nul();
                    $point = \JR::nul();
                    $start = \JR::i32($size - 2);
                    $index = 0;
                    for (; ($index < \JR::i32($size - 1)); $index = \JR::i32($index + 1)) {
                        if (($index == $start)) {
                            $this->setBasicColorP_1($this->startColor);
                            $this->basicSetColorUtil->setBasicColorP3_3($graphics, $this->getBasicColorP_0(), $this->getColor_0());
                        } else if ($geographicMapCellHistory->isVisited_1($geographicMapCellPosition)) {
                            $this->setBasicColorP_1($this->endColor);
                            $this->basicSetColorUtil->setBasicColorP3_3($graphics, $this->getBasicColorP_0(), $this->getColor_0());
                        } else {
                            $this->setBasicColorP_1($this->middleColor);
                            $this->basicSetColorUtil->setBasicColorP3_3($graphics, $this->getBasicColorP_0(), $this->getColor_0());
                        }
                        $geographicMapCellPosition = $list->get_1($index);
                        $point = $geographicMapCellPosition->getMidPoint_0();
                        $geographicMapCellPosition = $list->get_1(\JR::i32($index + 1));
                        $nextPoint = $geographicMapCellPosition->getMidPoint_0();
                        $this->linePathAnimation->paint_4($graphics, $point, $nextPoint, $tiledLayer);
                    }
                }
            }
        } catch (\Throwable $jxN76359) {
            $jcN76359 = \JR::caught($jxN76359);
            if (($jcN76359 is \java\lang\Exception)) {
                $e = $jcN76359;
            $this->logUtil->putF_3('Cleared Target', $this, \org\allbinary\graphics\displayable\CanvasStrings::getInstance_0()->PAINT);
            } else {
                throw $jxN76359;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_PathAnimation(): void {
    \org\allbinary\game\layer\PathAnimation::jclinit();
}

