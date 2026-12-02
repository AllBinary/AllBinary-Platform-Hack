// Generated Code Do Not Modify
namespace org\allbinary\thread;

class SoundThreadPool extends \java\lang\Object_ {
    public static bool $jci_SoundThreadPool = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_SoundThreadPool) {
            return;
        }
        self::$jci_SoundThreadPool = true;
        self::$instance = (new \org\allbinary\thread\ThreadPool())->jinit_ThreadPool_3('Sound', 1, \org\allbinary\thread\ThreadPool::$NORMAL_PRIORITY);
    }

    public function initFields_SoundThreadPool(): this {
        return $this;
    }

    public function jinit_SoundThreadPool_0(): this {
        $this->jinit_Object_0();
        $this->initFields_SoundThreadPool();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_SoundThreadPool(): void {
    \org\allbinary\thread\SoundThreadPool::jclinit();
}

