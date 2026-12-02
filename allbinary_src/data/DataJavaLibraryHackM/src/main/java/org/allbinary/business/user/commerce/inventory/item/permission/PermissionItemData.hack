// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\inventory\item\permission;

class PermissionItemData extends \java\lang\Object_ {
    public static bool $jci_PermissionItemData = false;
    public static dynamic $WHO = 'PERMISSIONSITEM_WHO';
    public static dynamic $WHAT = 'PERMISSIONSITEM_WHAT';
    public static dynamic $TYPE = 'PERMISSIONSITEM_TYPE';
    public static dynamic $START_TIME = 'PERMISSIONSITEM_START_TIME';
    public static dynamic $END_TIME = 'PERMISSIONSITEM_END_TIME';
    public static dynamic $REMOTE_ADDR = 'PERMISSIONSITEM_REMOTE_ADDR';

    public static function jclinit(): void {
        if (self::$jci_PermissionItemData) {
            return;
        }
        self::$jci_PermissionItemData = true;
    }

    public function initFields_PermissionItemData(): this {
        return $this;
    }

    public function jinit_PermissionItemData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PermissionItemData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_PermissionItemData(): void {
    \org\allbinary\business\user\commerce\inventory\item\permission\PermissionItemData::jclinit();
}

