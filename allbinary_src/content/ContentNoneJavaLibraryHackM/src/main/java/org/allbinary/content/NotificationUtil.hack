// Generated Code Do Not Modify
namespace org\allbinary\content;

class NotificationUtil extends \java\lang\Object_ {
    public static bool $jci_NotificationUtil = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_NotificationUtil) {
            return;
        }
        self::$jci_NotificationUtil = true;
        self::$SINGLETON = (new \org\allbinary\content\NotificationUtil())->jinit_NotificationUtil_0();
    }

    public function initFields_NotificationUtil(): this {
        return $this;
    }

    public function jinit_NotificationUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NotificationUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function notify_3(dynamic $command, dynamic $resource, dynamic $message): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_NotificationUtil(): void {
    \org\allbinary\content\NotificationUtil::jclinit();
}

