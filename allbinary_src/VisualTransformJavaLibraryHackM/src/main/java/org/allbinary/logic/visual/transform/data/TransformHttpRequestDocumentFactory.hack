// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\data;

class TransformHttpRequestDocumentFactory extends \java\lang\Object_ {
    public static bool $jci_TransformHttpRequestDocumentFactory = false;

    public static function jclinit(): void {
        if (self::$jci_TransformHttpRequestDocumentFactory) {
            return;
        }
        self::$jci_TransformHttpRequestDocumentFactory = true;
    }

    public function initFields_TransformHttpRequestDocumentFactory(): this {
        return $this;
    }
    public function jinit_TransformHttpRequestDocumentFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TransformHttpRequestDocumentFactory();
        return $this;
    }
    public static function getInstance_2(dynamic $pageContext, dynamic $weblisketSession): dynamic {
        return (new \org\allbinary\logic\visual\transform\data\TransformHttpRequestDocument())->jinit_TransformHttpRequestDocument_2($pageContext, $weblisketSession);
    }
}

<<__DynamicallyCallable>>
function jclinit_TransformHttpRequestDocumentFactory(): void {
    \org\allbinary\logic\visual\transform\data\TransformHttpRequestDocumentFactory::jclinit();
}

