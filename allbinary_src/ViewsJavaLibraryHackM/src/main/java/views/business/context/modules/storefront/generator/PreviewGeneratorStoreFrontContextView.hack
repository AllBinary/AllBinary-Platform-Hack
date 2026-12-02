// Generated Code Do Not Modify
namespace views\business\context\modules\storefront\generator;

class PreviewGeneratorStoreFrontContextView extends \views\business\context\modules\storefront\generator\GeneratorStoreFrontContextView {
    public dynamic $logUtil = null;
    public static bool $jci_PreviewGeneratorStoreFrontContextView = false;

    public static function jclinit(): void {
        if (self::$jci_PreviewGeneratorStoreFrontContextView) {
            return;
        }
        self::$jci_PreviewGeneratorStoreFrontContextView = true;
    }

    public function initFields_PreviewGeneratorStoreFrontContextView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_PreviewGeneratorStoreFrontContextView_1(dynamic $transformInfoInterface): this {
        $this->jinit_GeneratorStoreFrontContextView_1($transformInfoInterface);
        $this->initFields_PreviewGeneratorStoreFrontContextView();
        return $this;
    }
    public function view_0(): dynamic {
        try {
            $httpTransformInfoInterface = $this->getTransformInfoInterface_0();
            $httpTransformInfoInterface->getPropertiesHashMap_0()->put_2(\org\allbinary\logic\visual\transform\info\TransformInfoData::getInstance_0()->PARTIAL, (\JR::s(\org\allbinary\string\CommonSeps::getInstance_0()->SPACE) . \JR::s(\org\allbinary\logic\visual\transform\info\TransformInfosData::getInstance_0()->PREVIEW)));
            return $this->view_1(\org\allbinary\logic\visual\transform\info\TransformInfosData::getInstance_0()->PREVIEW);
        } catch (\Throwable $jxN69805) {
            $jcN69805 = \JR::caught($jxN69805);
            if (($jcN69805 is \java\lang\Exception)) {
                $e = $jcN69805;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN69805;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_PreviewGeneratorStoreFrontContextView(): void {
    \views\business\context\modules\storefront\generator\PreviewGeneratorStoreFrontContextView::jclinit();
}

