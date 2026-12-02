// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\sql;

class AbSqlTablePresentation extends \org\allbinary\logic\communication\sql\AbSqlBasic {
    public static bool $jci_AbSqlTablePresentation = false;

    public static function jclinit(): void {
        if (self::$jci_AbSqlTablePresentation) {
            return;
        }
        self::$jci_AbSqlTablePresentation = true;
    }

    public function initFields_AbSqlTablePresentation(): this {
        return $this;
    }
    public function jinit_AbSqlTablePresentation_1(dynamic $databaseConnectionInfoInterface): this {
        $this->jinit_AbSqlBasic_1($databaseConnectionInfoInterface);
        $this->initFields_AbSqlTablePresentation();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_AbSqlTablePresentation(): void {
    \org\allbinary\logic\communication\sql\AbSqlTablePresentation::jclinit();
}

