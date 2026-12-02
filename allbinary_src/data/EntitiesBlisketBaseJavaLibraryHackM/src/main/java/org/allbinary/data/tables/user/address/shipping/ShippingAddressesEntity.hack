// Generated Code Do Not Modify
namespace org\allbinary\data\tables\user\address\shipping;

class ShippingAddressesEntity extends \org\allbinary\data\tables\user\address\StreetAddressesEntity {
    public dynamic $TABLENAME = null;
    public static bool $jci_ShippingAddressesEntity = false;

    public static function jclinit(): void {
        if (self::$jci_ShippingAddressesEntity) {
            return;
        }
        self::$jci_ShippingAddressesEntity = true;
    }

    public function initFields_ShippingAddressesEntity(): this {
        $this->TABLENAME = 'shipping';
        return $this;
    }
    public function jinit_ShippingAddressesEntity_1(dynamic $userName): this {
        $this->jinit_StreetAddressesEntity_1($userName);
        $this->initFields_ShippingAddressesEntity();
        $this->setTableName_1($this->TABLENAME);
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_ShippingAddressesEntity(): void {
    \org\allbinary\data\tables\user\address\shipping\ShippingAddressesEntity::jclinit();
}

