// Generated Code Do Not Modify
namespace tags\admin\storefront\statistics;

class StoreFrontStatisticsTag extends \tags\StoreValidationTransformTag {
    public static bool $jci_StoreFrontStatisticsTag = false;

    public static function jclinit(): void {
        if (self::$jci_StoreFrontStatisticsTag) {
            return;
        }
        self::$jci_StoreFrontStatisticsTag = true;
    }

    public function initFields_StoreFrontStatisticsTag(): this {
        return $this;
    }
    public function jinit_StoreFrontStatisticsTag_0(): this {
        $this->jinit_StoreValidationTransformTag_0();
        $this->initFields_StoreFrontStatisticsTag();
        return $this;
    }
    public function doStartTag_0(): int {
        try {
            if (($this->getCommand_0() !== null)) {
                if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\globals\GLOBALS2::$VIEW) == 0)) {
                    $this->setName_1('Validation StoreFrontStatistics View');
                    $this->setObjectFile_1('views.admin.storefront.statistics.ValidationStoreFrontStatisticsView');
                } else {
                    throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('No Such View Command: ' . \JR::str($this->getCommand_0()))));
                }
                return parent::doStartTag_0();
            }
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Command Null'));
        } catch (\Throwable $jxN67445) {
            $jcN67445 = \JR::caught($jxN67445);
            if (($jcN67445 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN67445;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagLicensingRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else if (($jcN67445 is \java\lang\Exception)) {
                $e = $jcN67445;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN67445;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreFrontStatisticsTag(): void {
    \tags\admin\storefront\statistics\StoreFrontStatisticsTag::jclinit();
}

