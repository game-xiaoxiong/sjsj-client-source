package net.protocol.charge
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.Poster.FirstRechargeControl;
   import net.BufferFactory;
   import net.Gateway;
   import net.SendData;
   import ui.PopUpControl;
   import ui.activity.ActivityButtonContorl;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class CallbackReceiver
   {
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8216,onGetChargeStatus);
         Gateway.register(8218,onGetChargeGift);
      }
      
      public static function onGetChargeStatus(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:int = 0;
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:int = param1.readInt();
         var _loc4_:int = FirstRechargeControl.getInstance().CHARGE_ACTIVITY_TYPE;
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc6_ = param1.readInt();
            _loc7_ = param1.readInt();
            switch(_loc6_)
            {
               case _loc4_:
                  if(_loc2_ == 0)
                  {
                     _loc2_ = _loc6_;
                     _loc8_ = _loc7_;
                  }
                  break;
               case _loc4_ - 1:
                  if(_loc7_ == 2)
                  {
                     _loc2_ = _loc6_;
                     _loc8_ = _loc7_;
                  }
            }
            _loc5_++;
         }
         if(_loc2_ > 0)
         {
            FirstRechargeControl.getInstance().charge_show_tpye = _loc2_;
            FirstRechargeControl.getInstance().status = _loc8_;
            var _loc9_:int = _loc2_;
            if(_loc4_ !== _loc9_)
            {
               PopUpControl.closeAllPopUpPanel();
               FirstRechargeControl.getInstance().openPanel();
            }
            else if(_loc8_ == 2)
            {
               PopUpControl.closeAllPopUpPanel();
               FirstRechargeControl.getInstance().openPanel();
            }
            else
            {
               FirstRechargeControl.getInstance().updateActivity();
               if(_loc8_ == 3)
               {
                  ActivityButtonContorl.getInstance().popTeacherGiftBtn();
               }
            }
         }
      }
      
      public static function onGetChargeGift(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readInt();
         var _loc5_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               param1 = BufferFactory.createBufferEx(1577);
               SendData.sendGameData(param1);
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "uid":GameData.me.id,
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "soulId":_loc3_,
                  "Id":_loc4_
               });
               ReportLogUtils.send(_loc2_,"FirstRecharge");
               FirstRechargeControl.getInstance().closeTwoPanel();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("背包已满");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("奖励物品不存在");
               break;
            case 12:
               PromptControl.getInstance().autoDestroyText("未达到领取条件");
               break;
            case 13:
               PromptControl.getInstance().autoDestroyText("已经领取过了");
               break;
            case 14:
               PromptControl.getInstance().autoDestroyText("活动已经过期");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("未知错误");
         }
      }
   }
}

