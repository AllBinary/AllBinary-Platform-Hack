// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\smtp\queue;

class FileEmailQueue extends \java\lang\Object_ {
    public dynamic $domDocumentQueueInterface = null;
    public static bool $jci_FileEmailQueue = false;

    public static function jclinit(): void {
        if (self::$jci_FileEmailQueue) {
            return;
        }
        self::$jci_FileEmailQueue = true;
    }

    public function initFields_FileEmailQueue(): this {
        return $this;
    }
    public function jinit_FileEmailQueue_0(): this {
        $this->jinit_Object_0();
        $this->initFields_FileEmailQueue();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_FileEmailQueue(): void {
    \org\allbinary\logic\communication\smtp\queue\FileEmailQueue::jclinit();
}

