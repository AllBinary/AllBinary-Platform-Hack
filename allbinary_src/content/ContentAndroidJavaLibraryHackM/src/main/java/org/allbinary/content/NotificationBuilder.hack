// Generated Code Do Not Modify
namespace org\allbinary\content;

class NotificationBuilder extends \java\lang\Object_ {
    public static bool $jci_NotificationBuilder = false;
    public static dynamic $NULL_NOTIFICATION_BUILDER = null;

    public static function jclinit(): void {
        if (self::$jci_NotificationBuilder) {
            return;
        }
        self::$jci_NotificationBuilder = true;
        self::$NULL_NOTIFICATION_BUILDER = (new \org\allbinary\content\NotificationBuilder())->jinit_NotificationBuilder_0();
    }

    public function initFields_NotificationBuilder(): this {
        return $this;
    }

    public function jinit_NotificationBuilder_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NotificationBuilder();
        return $this;
    }
    public function build_5(dynamic $context, dynamic $command, dynamic $message, dynamic $integer, dynamic $pendingIntent): dynamic {
        return \org\allbinary\android\NullParcelable::$NULL_PARCELABLE;
    }
}

<<__DynamicallyCallable>>
function jclinit_NotificationBuilder(): void {
    \org\allbinary\content\NotificationBuilder::jclinit();
}

