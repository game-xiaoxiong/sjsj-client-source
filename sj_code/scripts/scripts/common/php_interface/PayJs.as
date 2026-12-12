package common.php_interface
{
   import Loading.LoadingConf;
   import cfg.staticCFG;
   import control.prompt.PromptWindowControl;
   import flash.external.ExternalInterface;
   import ui.activity.PromptMsgCanCallBack;
   
   public class PayJs
   {
      
      public function PayJs()
      {
         super();
      }
      
      public static function ShowPayView() : void
      {
         var _loc1_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         if(LoadingConf.g_isMobile)
         {
            _loc1_ = "需要在电脑上登录才能进行充值哦";
            _loc2_ = new PromptMsgCanCallBack(_loc1_,"系统提示",PromptWindowControl.PROMPT_TYPE_OK);
            _loc2_.yesLabel = "确认";
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
         else if(ExternalInterface.available)
         {
            ExternalInterface.call("ShowRecharge",staticCFG.userName);
         }
      }
   }
}

