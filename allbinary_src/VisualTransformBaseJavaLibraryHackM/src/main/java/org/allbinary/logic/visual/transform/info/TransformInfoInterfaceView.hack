// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\info;

class TransformInfoInterfaceView extends \java\lang\Object_ implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $transformInfoInterface = null;
    public static bool $jci_TransformInfoInterfaceView = false;

    public static function jclinit(): void {
        if (self::$jci_TransformInfoInterfaceView) {
            return;
        }
        self::$jci_TransformInfoInterfaceView = true;
    }

    public function initFields_TransformInfoInterfaceView(): this {
        return $this;
    }
    public function jinit_TransformInfoInterfaceView_1(dynamic $transformInfoInterface): this {
        $this->jinit_Object_0();
        $this->initFields_TransformInfoInterfaceView();
        $this->transformInfoInterface = $transformInfoInterface;
        return $this;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        return \org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_3($document, \org\allbinary\logic\visual\transform\info\TransformInfoData::getInstance_0()->NAME, $this->transformInfoInterface->toHashMap_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_TransformInfoInterfaceView(): void {
    \org\allbinary\logic\visual\transform\info\TransformInfoInterfaceView::jclinit();
}

