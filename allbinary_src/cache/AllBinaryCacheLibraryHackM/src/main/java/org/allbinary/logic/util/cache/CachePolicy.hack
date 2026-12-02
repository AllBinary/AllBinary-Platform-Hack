// Generated Code Do Not Modify
namespace org\allbinary\logic\util\cache;

class CachePolicy extends \java\lang\Object_ {
    public dynamic $name = null;
    public int $maxTime = 0;
    public int $maxSize = 0;
    public static bool $jci_CachePolicy = false;

    public static function jclinit(): void {
        if (self::$jci_CachePolicy) {
            return;
        }
        self::$jci_CachePolicy = true;
    }

    public function initFields_CachePolicy(): this {
        return $this;
    }
    public function jinit_CachePolicy_3(dynamic $name, int $maxTime, int $maxSize): this {
        $this->jinit_Object_0();
        $this->initFields_CachePolicy();
        $this->name = $name;
        $this->setMaxTime_1($maxTime);
        $this->setMaxSize_1($maxSize);
        return $this;
    }
    public function getMaxTime_0(): int {
        return $this->maxTime;
    }
    public function setMaxTime_1(int $maxTime): void {
        $this->maxTime = $maxTime;
    }
    public function getMaxSize_0(): int {
        return $this->maxSize;
    }
    public function setMaxSize_1(int $maxSize): void {
        $this->maxSize = $maxSize;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
}

<<__DynamicallyCallable>>
function jclinit_CachePolicy(): void {
    \org\allbinary\logic\util\cache\CachePolicy::jclinit();
}

