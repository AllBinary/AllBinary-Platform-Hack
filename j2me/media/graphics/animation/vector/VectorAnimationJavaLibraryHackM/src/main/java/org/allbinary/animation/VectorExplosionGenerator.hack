// Generated Code Do Not Modify
namespace org\allbinary\animation;

class VectorExplosionGenerator extends \java\lang\Object_ {
    public dynamic $RANDOM = null;
    public dynamic $ROTATION = null;
    public dynamic $vectorAnimationUtil = null;
    public dynamic $randomRotationFactory = null;
    public static bool $jci_VectorExplosionGenerator = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_VectorExplosionGenerator) {
            return;
        }
        self::$jci_VectorExplosionGenerator = true;
        self::$instance = (new \org\allbinary\animation\VectorExplosionGenerator())->jinit_VectorExplosionGenerator_0();
    }

    public function initFields_VectorExplosionGenerator(): this {
        $this->RANDOM = (new \org\allbinary\animation\VectorExplosionType())->jinit_VectorExplosionType_0();
        $this->ROTATION = (new \org\allbinary\animation\VectorExplosionType())->jinit_VectorExplosionType_0();
        $this->vectorAnimationUtil = \org\allbinary\animation\VectorAnimationUtil::getInstance_0();
        $this->randomRotationFactory = \org\allbinary\graphics\pipeline\RandomRotationFactory::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_VectorExplosionGenerator_0(): this {
        $this->jinit_Object_0();
        $this->initFields_VectorExplosionGenerator();
        return $this;
    }
    public function createList_3(dynamic $list, int $howMuch, dynamic $type): dynamic {
        $point = \JR::nul();
        $size = $list->size_0();
        $points = \JR::newArray2($size, 2, 0);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $point = $list->objectArray->a[$index];
            $points->a[$index]->a[0] = $point->getX_0();
            $points->a[$index]->a[1] = $point->getY_0();
        }
        return $this->createListFromPoints_4($list, $points, $howMuch, $type);
    }
    public function getInstance_3(dynamic $points, int $howMuch, dynamic $type): dynamic {
        $pointsBasicArrayList = $this->getInstanceStartFrame_4($points, $howMuch, $type, true);
        $tempBasicArrayList = $pointsBasicArrayList->objectArray->a[0];
        $newPoints = $this->vectorAnimationUtil->toAnimationArrayFromListOfPointListWithPointsPerFrame_2($pointsBasicArrayList, $tempBasicArrayList->size_0());
        return $newPoints;
    }
    public function getInstanceStartFrame_4(dynamic $points, int $howMuch, dynamic $type, bool $startFrame): dynamic {
        try {
            $pointsBasicArrayList = (new \org\allbinary\util\BasicArrayListS())->jinit_BasicArrayListS_1($howMuch);
            $pointsBasicArrayList->add_1($this->createPointsBasicArrayList_1($points));
            $frameIndex = 0;
            $tempBasicArrayList = \JR::nul();
            $pointBasicArrayList = \JR::nul();
            while (($frameIndex < $howMuch)) {
                $tempBasicArrayList = $pointsBasicArrayList->objectArray->a[$frameIndex];
                $pointBasicArrayList = $this->createListFromPoints_4($tempBasicArrayList, $points, $howMuch, $type);
                $pointsBasicArrayList->add_1($pointBasicArrayList);
                $frameIndex = \JR::i32($frameIndex + 1);
            }
            if ((!$startFrame)) {
                $pointsBasicArrayList->removeAt_1(0);
            }
            return $pointsBasicArrayList;
        } catch (\Throwable $jxN68196) {
            $jcN68196 = \JR::caught($jxN68196);
            if (($jcN68196 is \java\lang\Exception)) {
                $e = $jcN68196;
            throw \JR::t($e);
            } else {
                throw $jxN68196;
            }
        }
    }
    public function createListFromPoints_4(dynamic $tempBasicArrayList, dynamic $points, int $howMuch, dynamic $type): dynamic {
        $index = 0;
        $pointBasicArrayList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $sectionBasicArrayList = \JR::nul();
        while (($index < \JR::alen($points))) {
            $sectionBasicArrayList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            while (($points->a[$index]->a[0] != 1000)) {
                $sectionBasicArrayList->add_1($tempBasicArrayList->objectArray->a[$index]);
                $index = \JR::i32($index + 1);
                if (($index >= \JR::alen($points))) {
                    break;
                }
            }
            $sectionBasicArrayList = \org\allbinary\graphics\pipeline\RandomTranslation::getInstance_2($sectionBasicArrayList, $howMuch);
            if (($type === $this->ROTATION)) {
                $sectionBasicArrayList = $this->randomRotationFactory->getInstanceList_2($sectionBasicArrayList, $howMuch);
            }
            $size = $sectionBasicArrayList->size_0();
            $index2 = 0;
            for (; ($index2 < $size); $index2 = \JR::i32($index2 + 1)) {
                $pointBasicArrayList->add_1($sectionBasicArrayList->objectArray->a[$index2]);
            }
            if (($index >= \JR::alen($points))) {
                break;
            } else if (($points->a[$index]->a[0] == 1000)) {
                $pointBasicArrayList->add_1($tempBasicArrayList->objectArray->a[$index]);
                $index = \JR::i32($index + 1);
            }
        }
        return $pointBasicArrayList;
    }
    public function createPointsBasicArrayList_1(dynamic $points): dynamic {
        if ((\JR::alen($points) == 0)) {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Not Points Provided'));
        }
        $firstPointBasicArrayList = (new \org\allbinary\util\BasicArrayListS())->jinit_BasicArrayListS_1(\JR::alen($points));
        $pointFactory = \org\allbinary\graphics\PointFactory::getInstance_0();
        $index = 0;
        for (; ($index < \JR::alen($points)); $index = \JR::i32($index + 1)) {
            $firstPointBasicArrayList->add_1($pointFactory->createXY_2($points->a[$index]->a[0], $points->a[$index]->a[1]));
        }
        return $firstPointBasicArrayList;
    }
}

<<__DynamicallyCallable>>
function jclinit_VectorExplosionGenerator(): void {
    \org\allbinary\animation\VectorExplosionGenerator::jclinit();
}

