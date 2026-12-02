// Generated Code Do Not Modify
namespace org\allbinary\content;

class NotificationBuilderAPI23 extends \org\allbinary\content\NotificationBuilder {
    public static bool $jci_NotificationBuilderAPI23 = false;

    public static function jclinit(): void {
        if (self::$jci_NotificationBuilderAPI23) {
            return;
        }
        self::$jci_NotificationBuilderAPI23 = true;
    }

    public function initFields_NotificationBuilderAPI23(): this {
        return $this;
    }

    public function jinit_NotificationBuilderAPI23_0(): this {
        $this->jinit_NotificationBuilder_0();
        $this->initFields_NotificationBuilderAPI23();
        return $this;
    }
    public function build_5(dynamic $context, dynamic $command, dynamic $message, dynamic $integer, dynamic $pendingIntent): dynamic {
        $notification = (new \android\app\Notification_Builder())->jinit_Builder_1($context)->setSmallIcon_1(\JN::intValue_0($integer))->setTicker_1($message)->setWhen_1(\java\lang\System::currentTimeMillis_0())->setContentTitle_1($command->getLabel_0())->setContentText_1($message)->setContentIntent_1($pendingIntent)->build_0();
        return $notification;
    }
}

<<__DynamicallyCallable>>
function jclinit_NotificationBuilderAPI23(): void {
    \org\allbinary\content\NotificationBuilderAPI23::jclinit();
}

