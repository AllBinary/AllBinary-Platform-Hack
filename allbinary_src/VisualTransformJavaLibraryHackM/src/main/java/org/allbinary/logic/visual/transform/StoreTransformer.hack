// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform;

class StoreTransformer extends \org\allbinary\logic\visual\transform\BasicTransformer {
    public static bool $jci_StoreTransformer = false;

    public static function jclinit(): void {
        if (self::$jci_StoreTransformer) {
            return;
        }
        self::$jci_StoreTransformer = true;
    }

    public function initFields_StoreTransformer(): this {
        return $this;
    }
    public function jinit_StoreTransformer_2(dynamic $abeClientInformation, dynamic $transformInfoInterface): this {
        $this->jinit_BasicTransformer_2($abeClientInformation, $transformInfoInterface);
        $this->initFields_StoreTransformer();
        $this->setURIResolver_1((new \org\allbinary\data\tree\dom\StoreUriResolver())->jinit_StoreUriResolver_2($this->getTransformInfoInterface_0(), $this->getURIResolver_0()));
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreTransformer(): void {
    \org\allbinary\logic\visual\transform\StoreTransformer::jclinit();
}

