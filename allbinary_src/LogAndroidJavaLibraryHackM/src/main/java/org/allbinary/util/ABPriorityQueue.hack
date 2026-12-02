// Generated Code Do Not Modify
namespace org\allbinary\util;

class ABPriorityQueue extends \java\util\PriorityQueue {
    public static bool $jci_ABPriorityQueue = false;

    public static function jclinit(): void {
        if (self::$jci_ABPriorityQueue) {
            return;
        }
        self::$jci_ABPriorityQueue = true;
    }

    public function initFields_ABPriorityQueue(): this {
        return $this;
    }

    public function jinit_ABPriorityQueue_0(): this {
        $this->jinit_PriorityQueue_0();
        $this->initFields_ABPriorityQueue();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_ABPriorityQueue(): void {
    \org\allbinary\util\ABPriorityQueue::jclinit();
}

