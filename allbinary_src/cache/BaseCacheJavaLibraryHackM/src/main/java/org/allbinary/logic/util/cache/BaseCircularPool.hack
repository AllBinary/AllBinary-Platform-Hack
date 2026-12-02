// Generated Code Do Not Modify
namespace org\allbinary\logic\util\cache;

class BaseCircularPool extends \java\lang\Object_ {
    public dynamic $circularIndexUtil = null;
    public dynamic $OBJECT_ARRAY = null;
    public static bool $jci_BaseCircularPool = false;

    public static function jclinit(): void {
        if (self::$jci_BaseCircularPool) {
            return;
        }
        self::$jci_BaseCircularPool = true;
    }

    public function initFields_BaseCircularPool(): this {
        $this->circularIndexUtil = \org\allbinary\util\CircularIndexUtil::$NULL_CIRCULAR_INDEX_UTIL;
        $this->OBJECT_ARRAY = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT_ARRAY;
        return $this;
    }

    public function jinit_BaseCircularPool_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BaseCircularPool();
        return $this;
    }
    public function getNextInstance_0(): dynamic {
        $anyType = $this->OBJECT_ARRAY->a[$this->circularIndexUtil->getIndex_0()];
        $this->circularIndexUtil->next_0();
        return $anyType;
    }
    public function init_1(dynamic $allBinaryObjectFactoryInterface): void {
        $this->circularIndexUtil->setIndex_1(0);
        $size = $this->circularIndexUtil->getSize_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $this->OBJECT_ARRAY->a[$index] = $allBinaryObjectFactoryInterface->getInstance_0();
        }
    }
    public function getInstance_1(int $index): dynamic {
        return $this->OBJECT_ARRAY->a[$index];
    }
}

<<__DynamicallyCallable>>
function jclinit_BaseCircularPool(): void {
    \org\allbinary\logic\util\cache\BaseCircularPool::jclinit();
}

