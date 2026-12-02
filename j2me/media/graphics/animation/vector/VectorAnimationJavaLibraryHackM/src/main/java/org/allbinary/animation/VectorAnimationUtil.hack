// Generated Code Do Not Modify
namespace org\allbinary\animation;

class VectorAnimationUtil extends \java\lang\Object_ {
    public static bool $jci_VectorAnimationUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_VectorAnimationUtil) {
            return;
        }
        self::$jci_VectorAnimationUtil = true;
        self::$instance = (new \org\allbinary\animation\VectorAnimationUtil())->jinit_VectorAnimationUtil_0();
    }

    public function initFields_VectorAnimationUtil(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_VectorAnimationUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_VectorAnimationUtil();
        return $this;
    }
    public function toAnimationArrayFromListOfPointListWithPointsPerFrame_2(dynamic $vector, int $pointsPerFrame): dynamic {
        $size = $vector->size_0();
        $points = \JR::newArray3($size, $pointsPerFrame, 2, 0);
        $nextBasicArrayList = \JR::nul();
        $framePoints = \JR::nul();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $nextBasicArrayList = $vector->objectArray->a[$index];
            $framePoints = $this->toFrameArrayFromPointBasicArrayList_1($nextBasicArrayList);
            $pointIndex = 0;
            for (; ($pointIndex < \JR::alen($framePoints)); $pointIndex = \JR::i32($pointIndex + 1)) {
                $points->a[$index]->a[$pointIndex]->a[0] = $framePoints->a[$pointIndex]->a[0];
                $points->a[$index]->a[$pointIndex]->a[1] = $framePoints->a[$pointIndex]->a[1];
            }
        }
        return $points;
    }
    public function toAnimationArrayFromListOfPointList_1(dynamic $vector): dynamic {
        $size = $vector->size_0();
        $points = \JR::newArray3($size, 0, 0, 0);
        $nextBasicArrayList = \JR::nul();
        $framePoints = \JR::nul();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $nextBasicArrayList = $vector->objectArray->a[$index];
            $framePoints = $this->toFrameArrayFromPointBasicArrayList_1($nextBasicArrayList);
            $points->a[$index] = \JR::newArray2(\JR::alen($framePoints), 2, 0);
            $pointIndex = 0;
            for (; ($pointIndex < \JR::alen($framePoints)); $pointIndex = \JR::i32($pointIndex + 1)) {
                $points->a[$index]->a[$pointIndex]->a[0] = $framePoints->a[$pointIndex]->a[0];
                $points->a[$index]->a[$pointIndex]->a[1] = $framePoints->a[$pointIndex]->a[1];
            }
        }
        return $points;
    }
    public function toFrameArrayFromPointBasicArrayList_1(dynamic $list): dynamic {
        $points = \JR::newArray2($list->size_0(), 2, 0);
        $size = $list->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $nextPoint = $list->objectArray->a[$index];
            $points->a[$index]->a[0] = $nextPoint->getX_0();
            $points->a[$index]->a[1] = $nextPoint->getY_0();
        }
        return $points;
    }
}

<<__DynamicallyCallable>>
function jclinit_VectorAnimationUtil(): void {
    \org\allbinary\animation\VectorAnimationUtil::jclinit();
}

