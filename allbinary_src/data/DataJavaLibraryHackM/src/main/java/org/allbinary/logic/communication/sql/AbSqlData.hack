// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\sql;

class AbSqlData extends \java\lang\Object_ {
    public static bool $jci_AbSqlData = false;
    public static dynamic $ANYSINGLECHARACTERMATCH = '_';
    public static dynamic $ANYMULTICHARACTERMATCH = '%';
    public static int $MAXNUM = 19;
    public static int $MINSTRING = 1;
    public static int $MAXSTRING = 255;
    public static int $MAXBLOB = 32000;

    public static function jclinit(): void {
        if (self::$jci_AbSqlData) {
            return;
        }
        self::$jci_AbSqlData = true;
    }

    public function initFields_AbSqlData(): this {
        return $this;
    }
    public function jinit_AbSqlData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AbSqlData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_AbSqlData(): void {
    \org\allbinary\logic\communication\sql\AbSqlData::jclinit();
}

