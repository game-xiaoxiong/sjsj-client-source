package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="1000",height="560",backgroundColor="#000000",frameRate="24")]
   public class LoginInput_Res extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function LoginInput_Res()
      {
         super();
         this.resourceDic["SJ_LoginInputView"] = getDefinitionByName("SJ_LoginInputView") as Class;
         this.resourceDic["SJ_Login_UserNameRenderer"] = getDefinitionByName("SJ_Login_UserNameRenderer") as Class;
         this.resourceDic["Login_Status_Watting"] = getDefinitionByName("Login_Status_Watting") as Class;
         this.resourceDic["SJ_LoginView_BackGround"] = getDefinitionByName("SJ_LoginView_BackGround") as Class;
      }
   }
}

