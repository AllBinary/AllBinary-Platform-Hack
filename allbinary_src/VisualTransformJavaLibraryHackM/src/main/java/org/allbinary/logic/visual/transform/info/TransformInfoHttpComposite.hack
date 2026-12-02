// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\info;

class TransformInfoHttpComposite extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $transformInfoInterface = null;
    public static bool $jci_TransformInfoHttpComposite = false;

    public static function jclinit(): void {
        if (self::$jci_TransformInfoHttpComposite) {
            return;
        }
        self::$jci_TransformInfoHttpComposite = true;
    }

    public function initFields_TransformInfoHttpComposite(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_TransformInfoHttpComposite_1(dynamic $transformInfoInterface): this {
        $this->jinit_Object_0();
        $this->initFields_TransformInfoHttpComposite();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
            $this->logUtil->putF_3(('View Name: ' . \JR::s($transformInfoInterface->getName_0())), $this, $this->commonStrings->CONSTRUCTOR);
        }
        $this->transformInfoInterface = $transformInfoInterface;
        return $this;
    }
    public function getTransformInfoInterface_0(): dynamic {
        return $this->transformInfoInterface;
    }
    public function getWeblisketSession_0(): dynamic {
        return (new \org\allbinary\logic\communication\http\request\session\WeblisketSession())->jinit_WeblisketSession_2($this->getPropertiesHashMap_0(), $this->getPageContext_0());
    }
    public function getPageContext_0(): dynamic {
        return $this->transformInfoInterface->getPageContext_0();
    }
    public function getPropertiesHashMap_0(): dynamic {
        return $this->transformInfoInterface->getPropertiesHashMap_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_TransformInfoHttpComposite(): void {
    \org\allbinary\logic\visual\transform\info\TransformInfoHttpComposite::jclinit();
}

