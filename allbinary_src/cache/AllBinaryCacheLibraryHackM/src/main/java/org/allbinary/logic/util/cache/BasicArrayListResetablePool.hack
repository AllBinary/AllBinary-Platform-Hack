// Generated Code Do Not Modify
namespace org\allbinary\logic\util\cache;

class BasicArrayListResetablePool extends \org\allbinary\logic\util\cache\AbstractArrayListPool {
    public static bool $jci_BasicArrayListResetablePool = false;

    public static function jclinit(): void {
        if (self::$jci_BasicArrayListResetablePool) {
            return;
        }
        self::$jci_BasicArrayListResetablePool = true;
    }

    public function initFields_BasicArrayListResetablePool(): this {
        return $this;
    }
    public function jinit_BasicArrayListResetablePool_1(dynamic $cacheableInterfaceFactoryInterface): this {
        $this->jinit_AbstractArrayListPool_1($cacheableInterfaceFactoryInterface);
        $this->initFields_BasicArrayListResetablePool();
        return $this;
    }
    public function clear_0(): void {
    }
    public function remove_1(dynamic $key): dynamic {
        $size = $this->buffers->size_0();
        if (($size > 0)) {
            return $this->buffers->removeAt_1(\JR::i32($size - 1));
        } else {
            return $this->cacheableInterfaceFactoryInterface->getInstance_1($key);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicArrayListResetablePool(): void {
    \org\allbinary\logic\util\cache\BasicArrayListResetablePool::jclinit();
}

