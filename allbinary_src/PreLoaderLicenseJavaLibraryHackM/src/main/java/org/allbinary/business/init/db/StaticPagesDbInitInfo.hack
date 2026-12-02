// Generated Code Do Not Modify
namespace org\allbinary\business\init\db;

class StaticPagesDbInitInfo extends \org\allbinary\business\init\db\DbInitInfo {
    public static bool $jci_StaticPagesDbInitInfo = false;
    public static dynamic $INITFILE = 'staticpagesbinitdata.dat';

    public static function jclinit(): void {
        if (self::$jci_StaticPagesDbInitInfo) {
            return;
        }
        self::$jci_StaticPagesDbInitInfo = true;
    }

    public function initFields_StaticPagesDbInitInfo(): this {
        return $this;
    }
    public function jinit_StaticPagesDbInitInfo_0(): this {
        $this->jinit_DbInitInfo_2(self::$INITFILE, true);
        $this->initFields_StaticPagesDbInitInfo();
        return $this;
    }
    public function jinit_StaticPagesDbInitInfo_1(bool $read): this {
        $this->jinit_DbInitInfo_2(self::$INITFILE, $read);
        $this->initFields_StaticPagesDbInitInfo();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_StaticPagesDbInitInfo(): void {
    \org\allbinary\business\init\db\StaticPagesDbInitInfo::jclinit();
}

