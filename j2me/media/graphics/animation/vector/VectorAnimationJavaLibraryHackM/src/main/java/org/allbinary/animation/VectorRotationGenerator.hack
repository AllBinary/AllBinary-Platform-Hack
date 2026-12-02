// Generated Code Do Not Modify
namespace org\allbinary\animation;

class VectorRotationGenerator extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $vectorAnimationUtil = null;
    public dynamic $angleFactory = null;
    public static bool $jci_VectorRotationGenerator = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_VectorRotationGenerator) {
            return;
        }
        self::$jci_VectorRotationGenerator = true;
        self::$instance = (new \org\allbinary\animation\VectorRotationGenerator())->jinit_VectorRotationGenerator_0();
    }

    public function initFields_VectorRotationGenerator(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->vectorAnimationUtil = \org\allbinary\animation\VectorAnimationUtil::getInstance_0();
        $this->angleFactory = \org\allbinary\math\AngleFactory::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_VectorRotationGenerator_0(): this {
        $this->jinit_Object_0();
        $this->initFields_VectorRotationGenerator();
        return $this;
    }
    public function getInstance_1(dynamic $vectorRotationInfo): dynamic {
        return $this->getInstanceFrames_4($vectorRotationInfo->getWidth_0(), $vectorRotationInfo->getHeight_0(), $vectorRotationInfo->getPoints_0(), $vectorRotationInfo->getTotalFrames_0());
    }
    public function getInstanceFrames_4(int $width, int $height, dynamic $points, int $frames): dynamic {
        try {
            $totalAngle = $this->angleFactory->TOTAL_ANGLE;
            $angleIncrement = \JR::idiv($totalAngle, $frames);
            $pointsBasicArrayList = (new \org\allbinary\util\BasicArrayListS())->jinit_BasicArrayListS_1(\JR::idiv($totalAngle, $angleIncrement));
            $pointBasicArrayList = (new \org\allbinary\util\BasicArrayListS())->jinit_BasicArrayListS_1(\JR::alen($points));
            $pointFactory = \org\allbinary\graphics\PointFactory::getInstance_0();
            $size = \JR::alen($points);
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $pointBasicArrayList->add_1($pointFactory->createXY_2($points->a[$index]->a[0], $points->a[$index]->a[1]));
            }
            $index = 0;
            while (($index < $totalAngle)) {
                $pointsBasicArrayList->add_1($this->getListAtAngle_4($width, $height, $pointBasicArrayList, $this->angleFactory->getAt_1($index)));
                $index = \JR::i32($index + $angleIncrement);
            }
            $newPoints = $this->vectorAnimationUtil->toAnimationArrayFromListOfPointListWithPointsPerFrame_2($pointsBasicArrayList, $pointBasicArrayList->size_0());
            return $newPoints;
        } catch (\Throwable $jxN69020) {
            $jcN69020 = \JR::caught($jxN69020);
            if (($jcN69020 is \java\lang\Exception)) {
                $e = $jcN69020;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->GET_INSTANCE, $e);
            return \org\allbinary\logic\NullUtil::getInstance_0()->NULL_INT_ARRAY_ARRAY_ARRAY;
            } else {
                throw $jxN69020;
            }
        }
    }
    public function getListAtAngle_4(int $width, int $height, dynamic $pointBasicArrayList, dynamic $angle): dynamic {
        $graphicsPipe = (new \org\allbinary\graphics\pipeline\BasicGraphicsPipeline())->jinit_BasicGraphicsPipeline_1($pointBasicArrayList);
        $graphicsPipe->createMatrix_0();
        $graphicsPipe->translate_2(\JR::i32(-(\JR::shr($width, 1))), \JR::i32(-(\JR::shr($height, 1))));
        $graphicsPipe->rotateToAngle_1($angle);
        $graphicsPipe->translate_2((\JR::shr($width, 1)), (\JR::shr($height, 1)));
        return $graphicsPipe->getMatrix_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_VectorRotationGenerator(): void {
    \org\allbinary\animation\VectorRotationGenerator::jclinit();
}

