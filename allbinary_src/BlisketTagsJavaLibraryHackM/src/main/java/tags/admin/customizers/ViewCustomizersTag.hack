// Generated Code Do Not Modify
namespace tags\admin\customizers;

class ViewCustomizersTag extends \tags\StoreValidationTransformTag {
    public static bool $jci_ViewCustomizersTag = false;

    public static function jclinit(): void {
        if (self::$jci_ViewCustomizersTag) {
            return;
        }
        self::$jci_ViewCustomizersTag = true;
    }

    public function initFields_ViewCustomizersTag(): this {
        return $this;
    }
    public function jinit_ViewCustomizersTag_0(): this {
        $this->jinit_StoreValidationTransformTag_0();
        $this->initFields_ViewCustomizersTag();
        return $this;
    }
    public function doStartTag_0(): int {
        try {
            $this->setName_1('Add Validation Customizers View');
            $this->setObjectFile_1('views.admin.customizers.CustomizersValidationView');
            return parent::doStartTag_0();
        } catch (\Throwable $jxN67042) {
            $jcN67042 = \JR::caught($jxN67042);
            if (($jcN67042 is \java\lang\Exception)) {
                $e = $jcN67042;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN67042;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ViewCustomizersTag(): void {
    \tags\admin\customizers\ViewCustomizersTag::jclinit();
}

