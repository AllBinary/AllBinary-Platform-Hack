// Generated Code Do Not Modify
namespace org\bouncycastle\jce\provider;

class BouncyCastleProvider extends \java\security\Provider {
    public static bool $jci_BouncyCastleProvider = false;
    public static dynamic $info = 'BouncyCastle Security Provider v1.41';
    public static dynamic $PROVIDER_NAME = 'BC';

    public static function jclinit(): void {
        if (self::$jci_BouncyCastleProvider) {
            return;
        }
        self::$jci_BouncyCastleProvider = true;
    }

    public function initFields_BouncyCastleProvider(): this {
        return $this;
    }
    public function jinit_BouncyCastleProvider_0(): this {
        $this->jinit_Provider_3(self::$PROVIDER_NAME, 1.41, self::$info);
        $this->initFields_BouncyCastleProvider();
        return $this;
    }
    public function setParameter_2(dynamic $parameterName, dynamic $parameter): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_BouncyCastleProvider(): void {
    \org\bouncycastle\jce\provider\BouncyCastleProvider::jclinit();
}

