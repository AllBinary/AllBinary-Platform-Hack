// Generated Code Do Not Modify
namespace org\allbinary\logic\util\cache;

class BasicArrayListPool extends \org\allbinary\logic\util\cache\AbstractArrayListPool {
    public static bool $jci_BasicArrayListPool = false;

    public static function jclinit(): void {
        if (self::$jci_BasicArrayListPool) {
            return;
        }
        self::$jci_BasicArrayListPool = true;
    }

    public function initFields_BasicArrayListPool(): this {
        return $this;
    }
    public function jinit_BasicArrayListPool_1(dynamic $cacheableInterfaceFactoryInterface): this {
        $this->jinit_AbstractArrayListPool_1($cacheableInterfaceFactoryInterface);
        $this->initFields_BasicArrayListPool();
        return $this;
    }
    public function clear_0(): void {
        $this->buffers->clear_0();
    }
    public function remove_1(dynamic $key): dynamic {
        $size = $this->buffers->size_0();
        if (($size > 0)) {
            return $this->buffers->removeAt_1(\JR::i32($size - 1));
        } else {
            return $this->cacheableInterfaceFactoryInterface->getInstance_1($key);
        }
    }
    public function addAll_1(dynamic $usedList): void {
        $index = $usedList->size_0();
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $anyType = $usedList->objectArray->a[$index];
            $this->add_1($anyType);
        }
        $usedList->clear_0();
    }
    public function releaseUsedBackToPool_1(dynamic $usedList): void {
        $index = $usedList->size_0();
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $list = $usedList->objectArray->a[$index];
            if (($list->size_0() == 0)) {
                $usedList->removeAt_1($index);
                $this->add_1($list);
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicArrayListPool(): void {
    \org\allbinary\logic\util\cache\BasicArrayListPool::jclinit();
}

