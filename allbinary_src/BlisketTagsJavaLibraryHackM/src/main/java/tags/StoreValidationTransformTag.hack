// Generated Code Do Not Modify
namespace tags;

class StoreValidationTransformTag extends \tags\ValidationTransformTag {
    public dynamic $logUtil = null;
    public dynamic $storeName = null;
    public static bool $jci_StoreValidationTransformTag = false;

    public static function jclinit(): void {
        if (self::$jci_StoreValidationTransformTag) {
            return;
        }
        self::$jci_StoreValidationTransformTag = true;
    }

    public function initFields_StoreValidationTransformTag(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_StoreValidationTransformTag_0(): this {
        $this->jinit_ValidationTransformTag_0();
        $this->initFields_StoreValidationTransformTag();
        return $this;
    }
    public function setStoreName_1(dynamic $value): void {
        $this->storeName = $value;
        $this->getPropertiesHashMap_0()->put_2(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME, $this->storeName);
    }
    public function doStartTag_0(): int {
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAG)) {
                $this->logUtil->putF_3('Tag Start', $this, $this->tagStrings->DO_START_TAG);
            }
            return parent::doStartTag_0();
        } catch (\Throwable $jxN69162) {
            $jcN69162 = \JR::caught($jxN69162);
            if (($jcN69162 is \java\lang\Exception)) {
                $e = $jcN69162;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN69162;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreValidationTransformTag(): void {
    \tags\StoreValidationTransformTag::jclinit();
}

