// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\data;

class TransformDocumentFactory extends \java\lang\Object_ {
    public static bool $jci_TransformDocumentFactory = false;

    public static function jclinit(): void {
        if (self::$jci_TransformDocumentFactory) {
            return;
        }
        self::$jci_TransformDocumentFactory = true;
    }

    public function initFields_TransformDocumentFactory(): this {
        return $this;
    }
    public function jinit_TransformDocumentFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TransformDocumentFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return (new \org\allbinary\logic\visual\transform\data\TransformDocument())->jinit_TransformDocument_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_TransformDocumentFactory(): void {
    \org\allbinary\logic\visual\transform\data\TransformDocumentFactory::jclinit();
}

