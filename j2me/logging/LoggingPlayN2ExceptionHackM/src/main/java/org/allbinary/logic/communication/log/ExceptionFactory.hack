// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\log;

class ExceptionFactory extends \java\lang\Object_ {
    public static bool $jci_ExceptionFactory = false;

    public static function jclinit(): void {
        if (self::$jci_ExceptionFactory) {
            return;
        }
        self::$jci_ExceptionFactory = true;
    }

    public function initFields_ExceptionFactory(): this {
        return $this;
    }

    public function jinit_ExceptionFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ExceptionFactory();
        return $this;
    }
    public static function createThrowable_1(dynamic $message): dynamic {
        return (new \java\lang\Throwable())->jinit_Throwable_1($message);
    }
}

<<__DynamicallyCallable>>
function jclinit_ExceptionFactory(): void {
    \org\allbinary\logic\communication\log\ExceptionFactory::jclinit();
}

