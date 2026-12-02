// Generated Code Do Not Modify
namespace org\allbinary\logic\util\event;

class AllBinaryEventCircularPool extends \org\allbinary\logic\util\cache\BaseCircularPool {
    public static bool $jci_AllBinaryEventCircularPool = false;

    public static function jclinit(): void {
        if (self::$jci_AllBinaryEventCircularPool) {
            return;
        }
        self::$jci_AllBinaryEventCircularPool = true;
    }

    public function initFields_AllBinaryEventCircularPool(): this {
        return $this;
    }
    public function jinit_AllBinaryEventCircularPool_1(int $max): this {
        $this->jinit_BaseCircularPool_0();
        $this->initFields_AllBinaryEventCircularPool();
        $this->OBJECT_ARRAY = \JR::newArray($max, null);
        $this->circularIndexUtil = \org\allbinary\util\CircularIndexUtil::createInstance_1($max);
        return $this;
    }
    public function initAllBinaryEventCircularPool_1(dynamic $allBinaryEventObjectFactoryInterface): void {
        $this->circularIndexUtil->setIndex_1(0);
        $size = $this->circularIndexUtil->getSize_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $this->OBJECT_ARRAY->a[$index] = $allBinaryEventObjectFactoryInterface->getInstance_0();
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_AllBinaryEventCircularPool(): void {
    \org\allbinary\logic\util\event\AllBinaryEventCircularPool::jclinit();
}

