// Generated Code Do Not Modify
namespace org\allbinary\media\audio;

class AllBinaryMediaManagerShutdown extends \java\lang\Object_ {
    public static bool $jci_AllBinaryMediaManagerShutdown = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_AllBinaryMediaManagerShutdown) {
            return;
        }
        self::$jci_AllBinaryMediaManagerShutdown = true;
        self::$instance = (new \org\allbinary\media\audio\AllBinaryMediaManagerShutdown())->jinit_AllBinaryMediaManagerShutdown_0();
    }

    public function initFields_AllBinaryMediaManagerShutdown(): this {
        return $this;
    }

    public function jinit_AllBinaryMediaManagerShutdown_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AllBinaryMediaManagerShutdown();
        return $this;
    }
    public static function shutdown_1(dynamic $soundsFactoryInterface): void {
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $logUtil->putF_3($commonStrings->START, self::$instance, 'shutdown');
        \org\allbinary\media\audio\AllBinaryMediaManager::shutdown_1($soundsFactoryInterface);
    }
}

<<__DynamicallyCallable>>
function jclinit_AllBinaryMediaManagerShutdown(): void {
    \org\allbinary\media\audio\AllBinaryMediaManagerShutdown::jclinit();
}

