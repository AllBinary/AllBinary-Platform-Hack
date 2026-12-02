// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\inventory\item\download;

class DownloadItemData extends \java\lang\Object_ {
    public static bool $jci_DownloadItemData = false;
    public static dynamic $NAME = 'DOWNLOADITEM_NAME';
    public static dynamic $ID = 'DOWNLOADITEM_ID';
    public static dynamic $SYSTEM = 'DOWNLOADITEM_SYSTEM';
    public static dynamic $PLATFORM = 'DOWNLOADITEM_PLATFORM';
    public static dynamic $SPECIAL_NAME = 'DOWNLOADITEM_SPECIAL_NAME';
    public static dynamic $VERSION = 'DOWNLOADITEM_VERSION';
    public static dynamic $CHANGES = 'DOWNLOADITEM_CHANGES';
    public static dynamic $LICENSE_FILE = 'DOWNLOADITEM_LICENSE_FILE';
    public static dynamic $FILE = 'DOWNLOADITEM_FILE';
    public static dynamic $EXTRA_FILES = 'DOWNLOADITEM_EXTRA_FILES';
    public static dynamic $SIZE = 'DOWNLOADITEM_SIZE';
    public static dynamic $VALID_TIME = 'DOWNLOADITEM_VALID_TIME';
    public static dynamic $VALID_TIME_YEARS = 'DOWNLOADITEM_VALID_TIME_YEAR';
    public static dynamic $VALID_TIME_MONTHS = 'DOWNLOADITEM_VALID_TIME_MONTH';
    public static dynamic $VALID_TIME_DAYS = 'DOWNLOADITEM_VALID_TIME_DAY';
    public static dynamic $VALID_TIME_HOURS = 'DOWNLOADITEM_VALID_TIME_HOUR';
    public static dynamic $VALID_TIME_MINUTES = 'DOWNLOADITEM_VALID_TIME_MINUTES';
    public static dynamic $VALID_TIME_SECONDS = 'DOWNLOADITEM_VALID_TIME_SECONDS';
    public static dynamic $RETRIES = 'DOWNLOADITEM_RETRIES';

    public static function jclinit(): void {
        if (self::$jci_DownloadItemData) {
            return;
        }
        self::$jci_DownloadItemData = true;
    }

    public function initFields_DownloadItemData(): this {
        return $this;
    }

    public function jinit_DownloadItemData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DownloadItemData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_DownloadItemData(): void {
    \org\allbinary\business\user\commerce\inventory\item\download\DownloadItemData::jclinit();
}

