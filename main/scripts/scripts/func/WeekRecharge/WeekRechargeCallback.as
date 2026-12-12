package func.WeekRecharge
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.Gateway;
   import net.SendData;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class WeekRechargeCallback
   {
      
      private static var m_openWeek:Boolean;
      
      public function WeekRechargeCallback()
      {
         super();
      }
      
      public static function get openWeekGift() : Boolean
      {
         return m_openWeek;
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8825,onWeekChargeStatus);
         Gateway.register(8827,onWeekChargeGift);
      }
      
      public static function onWeekChargeStatus(param1:ByteArray) : void
      {
         var _loc4_:int = param1.readInt();
         WeekRrchareControl.getInstance().charge_show_tpye = _loc4_;
         var _loc5_:int = param1.readInt();
         WeekRrchareControl.getInstance().status = _loc5_;
         var _loc2_:int = param1.readInt();
         WeekRrchareControl.getInstance().limitTime = _loc2_;
         WeekRrchareControl.getInstance().updatePanel();
         var _loc3_:int = param1.readInt();
         m_openWeek = _loc3_ == 1;
         if(_loc3_ == 1)
         {
            TopButtonControl.getInstance().addDynamicBtn(69);
         }
         else
         {
            TopButtonControl.getInstance().removeDynamicButton(69);
         }
         if(_loc5_ == 2)
         {
            TopButtonControl.getInstance().removeDynamicButton(69);
         }
         if(_loc5_ == 1)
         {
            WeekRrchareControl.getInstance().openPanel();
         }
      }
      
      public static function onWeekChargeGift(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readInt();
         var _loc4_:int;
         switch(_loc4_ = param1.readShort())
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
                  "Id":_loc3_
               });
               ReportLogUtils.send(_loc2_,"WeekChargeGift");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("没有该项奖励");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("未完成");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("已领奖");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包已满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("未知错误");
         }
      }
   }
}

