// Generated Code Do Not Modify
namespace admin\taghelpers;

class DownloadItemsRequestHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_DownloadItemsRequestHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.DownloadItemsRequestHelper';
    public static dynamic $FACTORYNAME = 'DownloadItemsRequestHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_DownloadItemsRequestHelperFactory) {
            return;
        }
        self::$jci_DownloadItemsRequestHelperFactory = true;
    }

    public function initFields_DownloadItemsRequestHelperFactory(): this {
        return $this;
    }
    public function jinit_DownloadItemsRequestHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DownloadItemsRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_DownloadItemsRequestHelperFactory(): void {
    \admin\taghelpers\DownloadItemsRequestHelperFactory::jclinit();
}

