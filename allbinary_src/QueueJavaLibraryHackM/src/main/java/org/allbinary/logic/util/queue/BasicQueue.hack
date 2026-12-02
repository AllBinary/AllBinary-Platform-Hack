// Generated Code Do Not Modify
namespace org\allbinary\logic\util\queue;

class BasicQueue extends \java\lang\Object_ {
    public dynamic $queueVector = null;
    public static bool $jci_BasicQueue = false;

    public static function jclinit(): void {
        if (self::$jci_BasicQueue) {
            return;
        }
        self::$jci_BasicQueue = true;
    }

    public function initFields_BasicQueue(): this {
        $this->queueVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public function jinit_BasicQueue_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasicQueue();
        return $this;
    }
    public function offer_1(dynamic $anyType): bool {
        $this->queueVector->add_1($anyType);
        return true;
    }
    public function remove_1(dynamic $anyType): void {
        $this->queueVector->remove_1($anyType);
    }
    public function removeLast_0(): dynamic {
        $anyType = $this->queueVector->get_1(\JR::i32($this->queueVector->size_0() - 1));
        $this->queueVector->remove_1($anyType);
        return $anyType;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicQueue(): void {
    \org\allbinary\logic\util\queue\BasicQueue::jclinit();
}

