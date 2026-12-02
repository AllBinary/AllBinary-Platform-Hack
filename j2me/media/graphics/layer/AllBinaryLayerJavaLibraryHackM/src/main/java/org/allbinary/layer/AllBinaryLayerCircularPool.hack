// Generated Code Do Not Modify
namespace org\allbinary\layer;

class AllBinaryLayerCircularPool extends \org\allbinary\logic\util\cache\BaseCircularPool {
    public static bool $jci_AllBinaryLayerCircularPool = false;

    public static function jclinit(): void {
        if (self::$jci_AllBinaryLayerCircularPool) {
            return;
        }
        self::$jci_AllBinaryLayerCircularPool = true;
    }

    public function initFields_AllBinaryLayerCircularPool(): this {
        return $this;
    }
    public function jinit_AllBinaryLayerCircularPool_0(): this {
        $this->jinit_BaseCircularPool_0();
        $this->initFields_AllBinaryLayerCircularPool();
        return $this;
    }
    public function initAllBinaryLayerCircularPool_2(dynamic $allbinaryLayerFactoryInterface, int $total): void {
        $this->circularIndexUtil = \org\allbinary\util\CircularIndexUtil::createInstance_1($total);
        $this->OBJECT_ARRAY = \JR::newArray($total, null);
        $localIndex = 0;
        for (; ($localIndex < $total); $localIndex = \JR::i32($localIndex + 1)) {
            $this->OBJECT_ARRAY->a[$localIndex] = $allbinaryLayerFactoryInterface->getInstance_0();
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_AllBinaryLayerCircularPool(): void {
    \org\allbinary\layer\AllBinaryLayerCircularPool::jclinit();
}

