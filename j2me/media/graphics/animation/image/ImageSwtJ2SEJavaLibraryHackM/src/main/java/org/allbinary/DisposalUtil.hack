// Generated Code Do Not Modify
namespace org\allbinary;

class DisposalUtil extends \java\lang\Object_ {
    public dynamic $commonStrings = null;
    public static bool $jci_DisposalUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_DisposalUtil) {
            return;
        }
        self::$jci_DisposalUtil = true;
        self::$instance = (new \org\allbinary\DisposalUtil())->jinit_DisposalUtil_0();
    }

    public function initFields_DisposalUtil(): this {
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }

    public function jinit_DisposalUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DisposalUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function disposeImage_1(dynamic $image): void {
        if (($image === null)) {
            return;
        }
        if ($image->isMutable_0()) {
            $mutableImage = $image;
            $this->disposeResource_1($mutableImage->getImage_0());
        } else {
        }
    }
    public function disposeResource_1(dynamic $resource): void {
        if ((!$resource->isDisposed_0())) {
            \java\lang\System::$out->println_1($this->commonStrings->CLOSE);
            $resource->dispose_0();
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_DisposalUtil(): void {
    \org\allbinary\DisposalUtil::jclinit();
}

