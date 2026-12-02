// Generated Code Do Not Modify
namespace org\allbinary\data\tree\dom;

class URIResolverStrings extends \java\lang\Object_ {
    public dynamic $IMPORT_URL = null;
    public dynamic $ATTEMPT = null;
    public dynamic $BASE = null;
    public dynamic $NEW_PATH = null;
    public dynamic $NOTE = null;
    public dynamic $URL_GLOBAL = null;
    public dynamic $REQUIRED_EXTENSION = null;
    public dynamic $RESOLVE = null;
    public static bool $jci_URIResolverStrings = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_URIResolverStrings) {
            return;
        }
        self::$jci_URIResolverStrings = true;
        self::$instance = (new \org\allbinary\data\tree\dom\URIResolverStrings())->jinit_URIResolverStrings_0();
    }

    public function initFields_URIResolverStrings(): this {
        $this->IMPORT_URL = '/{import url}';
        $this->ATTEMPT = 'attempt to use xsl:import: href=';
        $this->BASE = "\nBase= ";
        $this->NEW_PATH = "\nNew path= ";
        $this->NOTE = "\nNote: ";
        $this->URL_GLOBAL = ' is a urlglobal';
        $this->REQUIRED_EXTENSION = "\nRequired Extension: ";
        $this->RESOLVE = 'resolve';
        return $this;
    }

    public function jinit_URIResolverStrings_0(): this {
        $this->jinit_Object_0();
        $this->initFields_URIResolverStrings();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_URIResolverStrings(): void {
    \org\allbinary\data\tree\dom\URIResolverStrings::jclinit();
}

