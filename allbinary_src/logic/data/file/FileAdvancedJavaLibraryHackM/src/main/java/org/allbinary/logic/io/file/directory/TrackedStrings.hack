// Generated Code Do Not Modify
namespace org\allbinary\logic\io\file\directory;

class TrackedStrings extends \java\lang\Object_ {
    public dynamic $TARGET_PATH_WINDOWS = null;
    public dynamic $TARGET_PATH_UNIX = null;
    public dynamic $HTML_TEMP = null;
    public dynamic $APPLICATION = null;
    public dynamic $APP = null;
    public dynamic $GIT_COMMAND = null;
    public dynamic $CHANGE_DIRECTORY_OPTION = null;
    public dynamic $LIST_FILES_COMMAND = null;
    public dynamic $ERROR_UNMATCH_OPTION = null;
    public dynamic $PATHSPEC_SEPARATOR = null;
    public dynamic $SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE = null;
    public static bool $jci_TrackedStrings = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TrackedStrings) {
            return;
        }
        self::$jci_TrackedStrings = true;
        self::$instance = (new \org\allbinary\logic\io\file\directory\TrackedStrings())->jinit_TrackedStrings_0();
    }

    public function initFields_TrackedStrings(): this {
        $this->TARGET_PATH_WINDOWS = "\\target\\";
        $this->TARGET_PATH_UNIX = '/target/';
        $this->HTML_TEMP = 'HTMLTemp';
        $this->APPLICATION = 'Application';
        $this->APP = "\\app";
        $this->GIT_COMMAND = 'git';
        $this->CHANGE_DIRECTORY_OPTION = '-C';
        $this->LIST_FILES_COMMAND = 'ls-files';
        $this->ERROR_UNMATCH_OPTION = '--error-unmatch';
        $this->PATHSPEC_SEPARATOR = '--';
        $this->SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE = '-z';
        return $this;
    }

    public function jinit_TrackedStrings_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TrackedStrings();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_TrackedStrings(): void {
    \org\allbinary\logic\io\file\directory\TrackedStrings::jclinit();
}

