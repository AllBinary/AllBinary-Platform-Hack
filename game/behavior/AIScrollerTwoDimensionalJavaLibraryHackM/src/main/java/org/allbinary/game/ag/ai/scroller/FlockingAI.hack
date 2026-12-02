// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai\scroller;

class FlockingAI extends \org\allbinary\game\ai\BasicAI {
    public int $allowedDistance = 0;
    public static bool $jci_FlockingAI = false;

    public static function jclinit(): void {
        if (self::$jci_FlockingAI) {
            return;
        }
        self::$jci_FlockingAI = true;
    }

    public function initFields_FlockingAI(): this {
        return $this;
    }
    public function jinit_FlockingAI_3(dynamic $hashtable, dynamic $ownerLayerInterface, dynamic $gameInput): this {
        $this->jinit_BasicAI_2($ownerLayerInterface, $gameInput);
        $this->initFields_FlockingAI();
        $allowedDistance = $hashtable->get_1(\org\allbinary\game\ag\ai\scroller\BasePatrolAI::$MAX_DISTANCE);
        $this->allowedDistance = \JN::intValue_0($allowedDistance);
        return $this;
    }
    public function processAI_1(dynamic $allBinaryLayerManager): void {
        $maxDistance = 0;
        $farAllbinaryLayer = \org\allbinary\layer\AllBinaryLayer::$NULL_ALLBINARY_LAYER;
        $groupLayerManagerListener = \org\allbinary\game\layer\identification\GroupLayerManagerListener::getInstance_0();
        $list = $groupLayerManagerListener->getList_1(\org\allbinary\game\identification\BasicGroupFactory::getInstance_0()->ENEMY);
        $size = $list->size_0();
        $allBinaryLayer = \JR::nul();
        $ownerLayerInterface = \JR::nul();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $allBinaryLayer = $list->get_1($index);
            if (($allBinaryLayer->getType_0() != \org\allbinary\game\layer\weapon\WeaponLayer::getStaticType_0())) {
                $distance = $this->getXYDistance_1($allBinaryLayer);
                if (($distance > $maxDistance)) {
                    $maxDistance = $distance;
                    $farAllbinaryLayer = $allBinaryLayer;
                    if (($distance > $this->allowedDistance)) {
                        break;
                    }
                }
            }
        }
        if (($maxDistance > $this->allowedDistance)) {
            if ((!\JR::same($farAllbinaryLayer, \org\allbinary\layer\AllBinaryLayer::$NULL_ALLBINARY_LAYER))) {
                $ownerLayerInterface = $this->getOwnerLayerInterface_0();
                if (($farAllbinaryLayer->getXP_0() < $ownerLayerInterface->getXP_0())) {
                    $this->processKeyAI_1(\javax\microedition\lcdui\Canvas::$LEFT);
                } else if (($farAllbinaryLayer->getXP_0() > $ownerLayerInterface->getXP_0())) {
                    $this->processKeyAI_1(\javax\microedition\lcdui\Canvas::$RIGHT);
                } else if (($farAllbinaryLayer->getYP_0() > $ownerLayerInterface->getYP_0())) {
                    $this->processKeyAI_1(\javax\microedition\lcdui\Canvas::$UP);
                } else if (($farAllbinaryLayer->getYP_0() < $ownerLayerInterface->getYP_0())) {
                    $this->processKeyAI_1(\javax\microedition\lcdui\Canvas::$DOWN);
                }
            }
        }
    }
    public function getXYDistance_1(dynamic $allBinaryLayer): int {
        $ownerLayerInterface = $this->getOwnerLayerInterface_0();
        $xTotalDistance = \JR::i32((\JR::i32($allBinaryLayer->getXP_0() + $allBinaryLayer->getHalfWidth_0())) - (\JR::i32($ownerLayerInterface->getXP_0() + $ownerLayerInterface->getHalfWidth_0())));
        $yTotalDistance = \JR::i32((\JR::i32($allBinaryLayer->getYP_0() + $allBinaryLayer->getHalfHeight_0())) - (\JR::i32($ownerLayerInterface->getYP_0() + $ownerLayerInterface->getHalfHeight_0())));
        $mathUtil = \org\allbinary\logic\math\MathUtil::getInstance_0();
        $totalDistance = \JR::i32($mathUtil->abs_1($xTotalDistance) + $mathUtil->abs_1($yTotalDistance));
        return $totalDistance;
    }
}

<<__DynamicallyCallable>>
function jclinit_FlockingAI(): void {
    \org\allbinary\game\ag\ai\scroller\FlockingAI::jclinit();
}

