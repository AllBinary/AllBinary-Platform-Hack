// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\log;

class PreLogUtil extends \java\lang\Object_ {
    public static bool $jci_PreLogUtil = false;

    public static function jclinit(): void {
        if (self::$jci_PreLogUtil) {
            return;
        }
        self::$jci_PreLogUtil = true;
    }

    public function initFields_PreLogUtil(): this {
        return $this;
    }
    public function jinit_PreLogUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PreLogUtil();
        return $this;
    }
    public static function put_3(dynamic $specialMessage, dynamic $anyType, dynamic $functionName): void {
        \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($specialMessage, $anyType, $functionName, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT);
    }
    public static function putOE_4(dynamic $specialMessage, dynamic $anyType, dynamic $functionName, dynamic $exception): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public static function putSE_4(dynamic $specialMessage, dynamic $className, dynamic $functionName, dynamic $exception): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_PreLogUtil(): void {
    \org\allbinary\logic\communication\log\PreLogUtil::jclinit();
}

