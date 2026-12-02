// Generated Code Do Not Modify
namespace org\allbinary\thirdparty\store;

class ThirdPartyStore extends \java\lang\Object_ {
    public bool $authorized = false;
    public dynamic $name = null;
    public static bool $jci_ThirdPartyStore = false;

    public static function jclinit(): void {
        if (self::$jci_ThirdPartyStore) {
            return;
        }
        self::$jci_ThirdPartyStore = true;
    }

    public function initFields_ThirdPartyStore(): this {
        return $this;
    }
    public function jinit_ThirdPartyStore_1(dynamic $name): this {
        $this->jinit_Object_0();
        $this->initFields_ThirdPartyStore();
        $this->name = $name;
        return $this;
    }
    public function authorize_1(dynamic $clientInformationInterface): void {
    }
    public function isAuthorized_0(): bool {
        return $this->authorized;
    }
    public function setAuthorized_1(bool $authorized): void {
        $this->authorized = $authorized;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
}

<<__DynamicallyCallable>>
function jclinit_ThirdPartyStore(): void {
    \org\allbinary\thirdparty\store\ThirdPartyStore::jclinit();
}

