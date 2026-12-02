// Generated Code Do Not Modify
namespace org\allbinary\logic\control\search;

class SearchData extends \java\lang\Object_ {
    public static bool $jci_SearchData = false;
    public static dynamic $TOTAL_NUMBER_PAGES = 'SEARCHDATA_TOTALNUMBEROFPAGES';
    public static dynamic $TOTAL_NUMBER_ITEMS_ON_THIS_PAGE = 'SEARCHDATA_TOTALNUMBEROFITEMSONTHISPAGE';
    public static dynamic $TOTAL_NUMBER_ITEMS = 'SEARCHDATA_TOTALNUMBEROFITEMS';
    public static int $DEFAULT_PAGE_LENGTH = 10;
    public static dynamic $GENERATESTATICPAGES = 'Generate Static Pages';
    public static dynamic $SEARCHBYSUMMARY = 'Search By Summary';
    public static dynamic $SEARCHBYDESCRIPTION = 'Search By Description';
    public static dynamic $SEARCHBYCATEGORY = 'Search By Category';
    public static dynamic $SEARCHCATEGORIES = 'Search Categories';
    public static dynamic $FILENAME = 'SEARCHDATA_BASEFILENAME';
    public static dynamic $COLUMNNAME = 'COLUMN_NAME';
    public static dynamic $COLUMNVALUE = 'COLUMN_VALUE';
    public static dynamic $PARAMS = 'SEARCHDATA_PARAMS';
    public static dynamic $LENGTH = 'SEARCHDATA_LENGTH';
    public static dynamic $ORDER = 'SEARCHDATA_ORDER';
    public static dynamic $PAGE = 'SEARCHDATA_PAGE';
    public static dynamic $FIELDS = 'SEARCHDATA_FIELDS';
    public static dynamic $FIELD = 'SEARCHDATA_FIELD';
    public static dynamic $SORTBY = 'SEARCHDATA_SORTBY';
    public static dynamic $TYPE = 'SEARCHDATA_TYPE';
    public static dynamic $PAGE_INFO = 'pageInfo';
    public static dynamic $SEARCH = 'search';
    public static dynamic $MAKEPUBLIC = 'Make Public';

    public static function jclinit(): void {
        if (self::$jci_SearchData) {
            return;
        }
        self::$jci_SearchData = true;
    }

    public function initFields_SearchData(): this {
        return $this;
    }
    public function jinit_SearchData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_SearchData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_SearchData(): void {
    \org\allbinary\logic\control\search\SearchData::jclinit();
}

