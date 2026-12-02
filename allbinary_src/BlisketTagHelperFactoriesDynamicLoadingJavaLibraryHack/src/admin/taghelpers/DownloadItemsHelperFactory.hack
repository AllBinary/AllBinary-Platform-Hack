// Generated Code Do Not Modify
namespace admin\taghelpers;

class DownloadItemsHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_DownloadItemsHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.DownloadItemsHelper';
    public static dynamic $FACTORYNAME = 'DownloadItemsHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_DownloadItemsHelperFactory) {
            return;
        }
        self::$jci_DownloadItemsHelperFactory = true;
    }

    public function initFields_DownloadItemsHelperFactory(): this {
        return $this;
    }
    public function jinit_DownloadItemsHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DownloadItemsHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_DownloadItemsHelperFactory(): void {
    \admin\taghelpers\DownloadItemsHelperFactory::jclinit();
}

