// Generated Code Do Not Modify
namespace org\allbinary\game\multiplayer\layer;

class RemoteInfo extends \java\lang\Object_ {
    public static bool $jci_RemoteInfo = false;
    public static int $NEW_PLAYER_ID = 0;
    public static dynamic $REMOTE_INFO = null;

    public static function jclinit(): void {
        if (self::$jci_RemoteInfo) {
            return;
        }
        self::$jci_RemoteInfo = true;
        self::$REMOTE_INFO = (new \org\allbinary\game\multiplayer\layer\RemoteInfo())->jinit_RemoteInfo_4(\org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING, -1, -1, self::$NEW_PLAYER_ID);
    }

    public function initFields_RemoteInfo(): this {
        return $this;
    }
    public function jinit_RemoteInfo_4(dynamic $username, int $actorSessionId, int $playerInputId, int $id): this {
        $this->jinit_Object_0();
        $this->initFields_RemoteInfo();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_RemoteInfo(): void {
    \org\allbinary\game\multiplayer\layer\RemoteInfo::jclinit();
}

