// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform;

class ContextTransformer extends \org\allbinary\logic\visual\transform\BasicTransformer {
    public static bool $jci_ContextTransformer = false;

    public static function jclinit(): void {
        if (self::$jci_ContextTransformer) {
            return;
        }
        self::$jci_ContextTransformer = true;
    }

    public function initFields_ContextTransformer(): this {
        return $this;
    }
    public function jinit_ContextTransformer_2(dynamic $abeClientInformation, dynamic $transformInfoInterface): this {
        $this->jinit_BasicTransformer_2($abeClientInformation, $transformInfoInterface);
        $this->initFields_ContextTransformer();
        $this->setURIResolver_1((new \org\allbinary\data\tree\dom\ContextUriResolver())->jinit_ContextUriResolver_1($this->getURIResolver_0()));
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_ContextTransformer(): void {
    \org\allbinary\logic\visual\transform\ContextTransformer::jclinit();
}

