// Generated Code Do Not Modify
namespace org\allbinary\graphics;

class GPointCircularPool extends \org\allbinary\logic\util\cache\BaseCircularPool {
    public static bool $jci_GPointCircularPool = false;

    public static function jclinit(): void {
        if (self::$jci_GPointCircularPool) {
            return;
        }
        self::$jci_GPointCircularPool = true;
    }

    public function initFields_GPointCircularPool(): this {
        return $this;
    }
    public function jinit_GPointCircularPool_1(int $size): this {
        $this->jinit_BaseCircularPool_0();
        $this->initFields_GPointCircularPool();
        $this->circularIndexUtil = \org\allbinary\util\CircularIndexUtil::createInstance_1($size);
        $this->OBJECT_ARRAY = \JR::newArray($size, null);
        $index = \JR::i32($size - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $this->OBJECT_ARRAY->a[$index] = \org\allbinary\graphics\CustomGPoint::getInstance3_2(0, 0);
        }
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_GPointCircularPool(): void {
    \org\allbinary\graphics\GPointCircularPool::jclinit();
}

