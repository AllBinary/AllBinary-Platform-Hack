// Generated Code Do Not Modify
namespace org\allbinary\logic\util\cache;

class AbstractArrayListPool extends \java\lang\Object_ implements \org\allbinary\logic\util\cache\PoolInterface {
    public dynamic $commonStrings = null;
    public dynamic $buffers = null;
    public dynamic $cacheableInterfaceFactoryInterface = null;
    public static bool $jci_AbstractArrayListPool = false;

    public static function jclinit(): void {
        if (self::$jci_AbstractArrayListPool) {
            return;
        }
        self::$jci_AbstractArrayListPool = true;
    }

    public function initFields_AbstractArrayListPool(): this {
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->buffers = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public function jinit_AbstractArrayListPool_1(dynamic $cacheableInterfaceFactoryInterface): this {
        $this->jinit_Object_0();
        $this->initFields_AbstractArrayListPool();
        $this->cacheableInterfaceFactoryInterface = $cacheableInterfaceFactoryInterface;
        return $this;
    }
    public function clear_0(): void {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($this->commonStrings->NOT_IMPLEMENTED));
    }
    public function remove_1(dynamic $key): dynamic {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($this->commonStrings->NOT_IMPLEMENTED));
    }
    public function add_1(dynamic $cacheableInterface): void {
        $this->buffers->add_1($cacheableInterface);
    }
    public function addArray_1(dynamic $cacheableInterfaces): void {
        $index = 0;
        for (; ($index < \JR::alen($cacheableInterfaces)); $index = \JR::i32($index + 1)) {
            $this->buffers->add_1($cacheableInterfaces->a[$index]);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_AbstractArrayListPool(): void {
    \org\allbinary\logic\util\cache\AbstractArrayListPool::jclinit();
}

