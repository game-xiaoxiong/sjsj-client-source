package control.events
{
   import flash.events.Event;
   
   public final class LoginEvent extends Event
   {
      
      public static const ROLE_LIST_GET:String = "roleListGet";
      
      public static const GOTO_CREATE_ROLE:String = "GotoCreateRole";
      
      public static const DELETE_ROLE:String = "DeleteRole";
      
      public static const RETURN_TO_LOGIN:String = "ReturnToLogin";
      
      public static const START_GAME:String = "StartGame";
      
      public static const READY_TO_GET_ROLE_LIST:String = "ReadyToGetRoleList";
      
      public static const ROLE_SELETED_AND_START_GAME:String = "RoleSelectedAndStartGame";
      
      public static const ROLE_SELETED_1:String = "RoleSelected1";
      
      public static const ROLE_SELETED_2:String = "RoleSelected2";
      
      public static const ROLE_SELETED_3:String = "RoleSelected3";
      
      public static const ROLE_SELETED_4:String = "RoleSelected4";
      
      public static const ROLE_SELETED_5:String = "RoleSelected5";
      
      public static const CREATE_RETURN:String = "createReturn";
      
      public static const LOGIN_CREATE_ROLE:String = "loginCreateRole";
      
      public static const LOGIN_SET_BAR_DATA:String = "loginSetBarData";
      
      public static const READY_TO_GET_BAR_DATA:String = "ReadyToGetBarData";
      
      public static const LOGIN_CREATE_ROLE_SELECT1:String = "loginCreateRoleSelect1";
      
      public static const LOGIN_CREATE_ROLE_SELECT2:String = "loginCreateRoleSelect2";
      
      public static const LOGIN_CREATE_ROLE_SELECT3:String = "loginCreateRoleSelect3";
      
      public static const LOGIN_CREATE_ROLE_SELECT4:String = "loginCreateRoleSelect4";
      
      public static const LOGIN_CREATE_ROLE_SELECT5:String = "loginCreateRoleSelect5";
      
      public var data:*;
      
      public function LoginEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super(param1,param2,param3);
      }
   }
}

