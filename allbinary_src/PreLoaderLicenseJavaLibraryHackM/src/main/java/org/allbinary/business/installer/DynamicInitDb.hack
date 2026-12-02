// Generated Code Do Not Modify
namespace org\allbinary\business\installer;

class DynamicInitDb extends \org\allbinary\business\installer\InitDb {
    public static bool $jci_DynamicInitDb = false;

    public static function jclinit(): void {
        if (self::$jci_DynamicInitDb) {
            return;
        }
        self::$jci_DynamicInitDb = true;
    }

    public function initFields_DynamicInitDb(): this {
        return $this;
    }
    public function jinit_DynamicInitDb_1(dynamic $abeClientInformation): this {
        $this->jinit_InitDb_0();
        $this->initFields_DynamicInitDb();
        $this->setHelper_1(\org\allbinary\business\init\db\InitDbHelperFactory::getInstance_1($abeClientInformation));
        return $this;
    }
    public function jinit_DynamicInitDb_2(dynamic $abeClientInformation, dynamic $databaseConnectionInfoInterface): this {
        $this->jinit_InitDb_0();
        $this->initFields_DynamicInitDb();
        $this->setHelper_1(\org\allbinary\business\init\db\InitDbHelperFactory::getInstance_2($abeClientInformation, $databaseConnectionInfoInterface));
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_DynamicInitDb(): void {
    \org\allbinary\business\installer\DynamicInitDb::jclinit();
}

