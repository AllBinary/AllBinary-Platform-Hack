// Generated Code Do Not Modify
namespace org\allbinary\game\score\remote;

class RemoteHighScoresProcessorFactory extends \java\lang\Object_ {
    public static bool $jci_RemoteHighScoresProcessorFactory = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_RemoteHighScoresProcessorFactory) {
            return;
        }
        self::$jci_RemoteHighScoresProcessorFactory = true;
        self::$SINGLETON = (new \org\allbinary\game\score\remote\RemoteHighScoresProcessor())->jinit_RemoteHighScoresProcessor_0();
    }

    public function initFields_RemoteHighScoresProcessorFactory(): this {
        return $this;
    }

    public function jinit_RemoteHighScoresProcessorFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_RemoteHighScoresProcessorFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
}

<<__DynamicallyCallable>>
function jclinit_RemoteHighScoresProcessorFactory(): void {
    \org\allbinary\game\score\remote\RemoteHighScoresProcessorFactory::jclinit();
}

