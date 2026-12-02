// Generated Code Do Not Modify
namespace org\allbinary\vector;

class PointsUtil extends \java\lang\Object_ {
    public static bool $jci_PointsUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_PointsUtil) {
            return;
        }
        self::$jci_PointsUtil = true;
        self::$instance = (new \org\allbinary\vector\PointsUtil())->jinit_PointsUtil_0();
    }

    public function initFields_PointsUtil(): this {
        return $this;
    }

    public function jinit_PointsUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PointsUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function adjustXY_3(dynamic $points, int $x, int $y): dynamic {
        $size = \JR::alen($points);
        $newPoints = \JR::newArray3($size, 0, 0, 0);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $size2 = \JR::alen($points->a[$index]);
            $newPoints->a[$index] = \JR::newArray2($size2, 2, 0);
            $index2 = 0;
            for (; ($index2 < $size2); $index2 = \JR::i32($index2 + 1)) {
                if (($points->a[$index]->a[$index2]->a[0] != 1000)) {
                    $newPoints->a[$index]->a[$index2]->a[0] = \JR::arith('PLUS', $points->a[$index]->a[$index2]->a[0], $x);
                    $newPoints->a[$index]->a[$index2]->a[1] = \JR::arith('PLUS', $points->a[$index]->a[$index2]->a[1], $y);
                } else {
                    $newPoints->a[$index]->a[$index2]->a[0] = 1000;
                    $newPoints->a[$index]->a[$index2]->a[1] = 1000;
                }
            }
        }
        return $newPoints;
    }
    public function adjust_2(dynamic $points, int $both): dynamic {
        return $this->adjust_3($points, $both, $both);
    }
    public function adjust_3(dynamic $points, int $x, int $y): dynamic {
        $newPoints = \JR::newArray2(\JR::alen($points), 2, 0);
        $index2 = 0;
        for (; ($index2 < \JR::alen($points)); $index2 = \JR::i32($index2 + 1)) {
            if (($points->a[$index2]->a[0] != 1000)) {
                $newPoints->a[$index2]->a[0] = \JR::arith('PLUS', $points->a[$index2]->a[0], $x);
                $newPoints->a[$index2]->a[1] = \JR::arith('PLUS', $points->a[$index2]->a[1], $y);
            } else {
                $newPoints->a[$index2]->a[0] = 1000;
                $newPoints->a[$index2]->a[1] = 1000;
            }
        }
        return $newPoints;
    }
}

<<__DynamicallyCallable>>
function jclinit_PointsUtil(): void {
    \org\allbinary\vector\PointsUtil::jclinit();
}

