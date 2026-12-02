// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\log\config\type;

class LogConfigTypes extends \java\lang\Object_ {
    public static bool $jci_LogConfigTypes = false;
    public static dynamic $LOGGING = null;

    public static function jclinit(): void {
        if (self::$jci_LogConfigTypes) {
            return;
        }
        self::$jci_LogConfigTypes = true;
        self::$LOGGING = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
    }

    public function initFields_LogConfigTypes(): this {
        return $this;
    }
    public function jinit_LogConfigTypes_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LogConfigTypes();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_LogConfigTypes(): void {
    \org\allbinary\logic\communication\log\config\type\LogConfigTypes::jclinit();
}

