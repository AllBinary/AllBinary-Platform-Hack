// Generated Code Do Not Modify
namespace org\allbinary\data\tables\user\address\billing;

class BillingAddressesEntity extends \org\allbinary\data\tables\user\address\StreetAddressesEntity {
    public dynamic $TABLENAME = null;
    public static bool $jci_BillingAddressesEntity = false;

    public static function jclinit(): void {
        if (self::$jci_BillingAddressesEntity) {
            return;
        }
        self::$jci_BillingAddressesEntity = true;
    }

    public function initFields_BillingAddressesEntity(): this {
        $this->TABLENAME = 'billing';
        return $this;
    }
    public function jinit_BillingAddressesEntity_1(dynamic $userName): this {
        $this->jinit_StreetAddressesEntity_1($userName);
        $this->initFields_BillingAddressesEntity();
        $this->setTableName_1($this->TABLENAME);
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_BillingAddressesEntity(): void {
    \org\allbinary\data\tables\user\address\billing\BillingAddressesEntity::jclinit();
}

