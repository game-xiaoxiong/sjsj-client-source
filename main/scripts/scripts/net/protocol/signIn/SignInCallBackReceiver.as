package net.protocol.signIn
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.MieMieYear.MieMieYearControl;
   import func.signIn.SignInControl;
   import net.Gateway;
   import ui.newGuide.NewGuideControl;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class SignInCallBackReceiver
   {
      
      private static var is_open:Boolean = false;
      
      public function SignInCallBackReceiver()
      {
         super();
      }
      
      public static function initRegester() : void
      {
         Gateway.register(8234,receiveSignInInfo);
         Gateway.register(8235,getRewardRes);
         Gateway.register(8916,getFreeRes);
      }
      
      private static function receiveSignInInfo(param1:ByteArray) : void
      {
         var _loc8_:int = 0;
         var _loc5_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc9_:int = 0;
         var _loc2_:int = 0;
         var _loc7_:int = 0;
         var _loc10_:int = int(ByteArrayUtilsForRead.readInt(param1));
         if(_loc10_ <= 0)
         {
            SignInControl.getInstance().receiveSignInInfo(0,null,0);
            SignInControl.getInstance().last_sign_time = 0;
         }
         else
         {
            _loc8_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc5_ = [];
            _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc4_ = 1;
            while(_loc4_ <= _loc3_)
            {
               _loc6_ = int(ByteArrayUtilsForRead.readInt(param1));
               _loc5_[_loc4_] = _loc6_;
               _loc4_++;
            }
            _loc9_ = int(ByteArrayUtilsForRead.readInt(param1));
            SignInControl.getInstance().isShow = _loc9_;
            _loc2_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc7_ = int(ByteArrayUtilsForRead.readShort(param1));
            SignInControl.getInstance().isFirst = _loc2_;
            SignInControl.getInstance().receiveSignInInfo(_loc10_,_loc5_,_loc7_);
            SignInControl.getInstance().last_sign_time = _loc8_;
         }
         if(SignInControl.getInstance().checkTodaySigned() == false && is_open == false)
         {
            if(!NewGuideControl.getInstance().isInGuide())
            {
               MieMieYearControl.getInstance().openPanelQiandao();
            }
            SignInSend.sendHandleRequest("set",1);
            is_open = true;
         }
      }
      
      private static function getFreeRes(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc3_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("补签成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "Free":1
               });
               ReportLogUtils.send(_loc2_,"receiveSignIn");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("无法补签");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("元宝不足");
         }
      }
      
      private static function getRewardRes(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int;
         switch((_loc4_ = int(ByteArrayUtilsForRead.readInt(param1))).toString())
         {
            case "0":
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "index":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveSignIn");
               break;
            case "1":
               break;
            case "-1":
               PromptControl.getInstance().autoDestroyText("签到次数不够，或奖励已领取");
               break;
            case "-2":
               PromptControl.getInstance().autoDestroyText("背包已满");
               break;
            case "-3":
               PromptControl.getInstance().autoDestroyText("签到已领取");
               break;
            case "-4":
               PromptControl.getInstance().autoDestroyText("礼包不存在或背包满");
         }
      }
   }
}

