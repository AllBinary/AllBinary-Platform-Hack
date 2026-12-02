// Generated Code Do Not Modify
namespace org\allbinary\logic\system\hardware\components\linux;

class CpuInfo extends \java\lang\Object_ {
    public dynamic $name = null;
    public static bool $jci_CpuInfo = false;
    public static dynamic $PROCESSOR = null;
    public static dynamic $VENDORID = null;
    public static dynamic $CPUFAMILY = null;
    public static dynamic $MODEL = null;
    public static dynamic $MODELNAME = null;
    public static dynamic $STEPPING = null;
    public static dynamic $CPUMHZ = null;
    public static dynamic $CACHESIZE = null;
    public static dynamic $FDIVBUG = null;
    public static dynamic $HLTBUG = null;
    public static dynamic $F00FBUG = null;
    public static dynamic $COMABUG = null;
    public static dynamic $FPU = null;
    public static dynamic $FPUEXCEPTION = null;
    public static dynamic $CPUIDLEVEL = null;
    public static dynamic $WP = null;
    public static dynamic $FLAGS = null;
    public static dynamic $BOGOMIPS = null;

    public static function jclinit(): void {
        if (self::$jci_CpuInfo) {
            return;
        }
        self::$jci_CpuInfo = true;
        self::$PROCESSOR = (new \org\allbinary\logic\system\hardware\components\linux\CpuInfo())->jinit_CpuInfo_1('processor');
        self::$VENDORID = (new \org\allbinary\logic\system\hardware\components\linux\CpuInfo())->jinit_CpuInfo_1('vendor_id');
        self::$CPUFAMILY = (new \org\allbinary\logic\system\hardware\components\linux\CpuInfo())->jinit_CpuInfo_1('cpu family');
        self::$MODEL = (new \org\allbinary\logic\system\hardware\components\linux\CpuInfo())->jinit_CpuInfo_1('model');
        self::$MODELNAME = (new \org\allbinary\logic\system\hardware\components\linux\CpuInfo())->jinit_CpuInfo_1('model name');
        self::$STEPPING = (new \org\allbinary\logic\system\hardware\components\linux\CpuInfo())->jinit_CpuInfo_1('stepping');
        self::$CPUMHZ = (new \org\allbinary\logic\system\hardware\components\linux\CpuInfo())->jinit_CpuInfo_1('cpu MHz');
        self::$CACHESIZE = (new \org\allbinary\logic\system\hardware\components\linux\CpuInfo())->jinit_CpuInfo_1('cache size');
        self::$FDIVBUG = (new \org\allbinary\logic\system\hardware\components\linux\CpuInfo())->jinit_CpuInfo_1('fdiv_bug');
        self::$HLTBUG = (new \org\allbinary\logic\system\hardware\components\linux\CpuInfo())->jinit_CpuInfo_1('hlt_bug');
        self::$F00FBUG = (new \org\allbinary\logic\system\hardware\components\linux\CpuInfo())->jinit_CpuInfo_1('f00f_bug');
        self::$COMABUG = (new \org\allbinary\logic\system\hardware\components\linux\CpuInfo())->jinit_CpuInfo_1('coma_bug');
        self::$FPU = (new \org\allbinary\logic\system\hardware\components\linux\CpuInfo())->jinit_CpuInfo_1('fpu');
        self::$FPUEXCEPTION = (new \org\allbinary\logic\system\hardware\components\linux\CpuInfo())->jinit_CpuInfo_1('fpu_exception');
        self::$CPUIDLEVEL = (new \org\allbinary\logic\system\hardware\components\linux\CpuInfo())->jinit_CpuInfo_1('cache size');
        self::$WP = (new \org\allbinary\logic\system\hardware\components\linux\CpuInfo())->jinit_CpuInfo_1('yes');
        self::$FLAGS = (new \org\allbinary\logic\system\hardware\components\linux\CpuInfo())->jinit_CpuInfo_1('flags');
        self::$BOGOMIPS = (new \org\allbinary\logic\system\hardware\components\linux\CpuInfo())->jinit_CpuInfo_1('bogomips');
    }

    public function initFields_CpuInfo(): this {
        return $this;
    }
    public function jinit_CpuInfo_1(dynamic $name): this {
        $this->jinit_Object_0();
        $this->initFields_CpuInfo();
        $this->name = $name;
        return $this;
    }
    public function toString_0(): dynamic {
        return $this->name;
    }
}

<<__DynamicallyCallable>>
function jclinit_CpuInfo(): void {
    \org\allbinary\logic\system\hardware\components\linux\CpuInfo::jclinit();
}

