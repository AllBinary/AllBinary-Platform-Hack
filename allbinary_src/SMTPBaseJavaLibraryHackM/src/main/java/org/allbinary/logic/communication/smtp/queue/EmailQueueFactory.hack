// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\smtp\queue;

class EmailQueueFactory extends \java\lang\Object_ {
    public static bool $jci_EmailQueueFactory = false;
    public static dynamic $emailQueueInterface = null;

    public static function jclinit(): void {
        if (self::$jci_EmailQueueFactory) {
            return;
        }
        self::$jci_EmailQueueFactory = true;
        self::$emailQueueInterface = \org\allbinary\logic\communication\smtp\queue\BasicEmailQueue::getInstance_0();
    }

    public function initFields_EmailQueueFactory(): this {
        return $this;
    }
    public function jinit_EmailQueueFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_EmailQueueFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$emailQueueInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_EmailQueueFactory(): void {
    \org\allbinary\logic\communication\smtp\queue\EmailQueueFactory::jclinit();
}

