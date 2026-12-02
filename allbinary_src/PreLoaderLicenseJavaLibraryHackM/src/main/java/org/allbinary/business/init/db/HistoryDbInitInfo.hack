// Generated Code Do Not Modify
namespace org\allbinary\business\init\db;

class HistoryDbInitInfo extends \org\allbinary\business\init\db\DbInitInfo {
    public static bool $jci_HistoryDbInitInfo = false;
    public static dynamic $INITFILE = 'historydbinitdata.dat';

    public static function jclinit(): void {
        if (self::$jci_HistoryDbInitInfo) {
            return;
        }
        self::$jci_HistoryDbInitInfo = true;
    }

    public function initFields_HistoryDbInitInfo(): this {
        return $this;
    }
    public function jinit_HistoryDbInitInfo_0(): this {
        $this->jinit_DbInitInfo_2(self::$INITFILE, true);
        $this->initFields_HistoryDbInitInfo();
        return $this;
    }
    public function jinit_HistoryDbInitInfo_1(bool $read): this {
        $this->jinit_DbInitInfo_2(self::$INITFILE, $read);
        $this->initFields_HistoryDbInitInfo();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_HistoryDbInitInfo(): void {
    \org\allbinary\business\init\db\HistoryDbInitInfo::jclinit();
}

