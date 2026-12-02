// Generated Code Do Not Modify
namespace views\business\context\modules\storefront\generator;

class GeneratorStoreFrontContextView extends \views\business\context\modules\storefront\HttpStoreComponentView {
    public dynamic $logUtil = null;
    public static bool $jci_GeneratorStoreFrontContextView = false;

    public static function jclinit(): void {
        if (self::$jci_GeneratorStoreFrontContextView) {
            return;
        }
        self::$jci_GeneratorStoreFrontContextView = true;
    }

    public function initFields_GeneratorStoreFrontContextView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_GeneratorStoreFrontContextView_1(dynamic $transformInfoInterface): this {
        $this->jinit_HttpStoreComponentView_1($transformInfoInterface);
        $this->initFields_GeneratorStoreFrontContextView();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
            $this->logUtil->putF_3(('View Name: ' . \JR::s($transformInfoInterface->getName_0())), $this, $this->commonStrings->CONSTRUCTOR);
        }
        return $this;
    }
    public function view_1(dynamic $group): dynamic {
        $result = \org\allbinary\logic\visual\transform\generator\TransformsGeneratorUtil::getInstance_0()->generateComponentsFromObjectConfig_3($this->abeClientInformation, $this->getTransformInfoInterface_0(), $group);
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPEXTRAOUTPUT)) {
            return $result;
        } else {
            return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        }
    }
    public function view_0(): dynamic {
        try {
            return $this->view_1(\org\allbinary\logic\visual\transform\info\TransformInfosData::getInstance_0()->ALL);
        } catch (\Throwable $jxN70186) {
            $jcN70186 = \JR::caught($jxN70186);
            if (($jcN70186 is \java\lang\Exception)) {
                $e = $jcN70186;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN70186;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_GeneratorStoreFrontContextView(): void {
    \views\business\context\modules\storefront\generator\GeneratorStoreFrontContextView::jclinit();
}

