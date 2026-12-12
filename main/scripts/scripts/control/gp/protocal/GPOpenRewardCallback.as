package control.gp.protocal
{
   import control.gp.GPControl;
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.chuochuowo.changeAbility.ChangeAbilityModule;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class GPOpenRewardCallback
   {
      
      public function GPOpenRewardCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(6931,onRetST_VIP_OPEN_REWARD);
         Gateway.register(6929,receive_vip_open_data);
      }
      
      private static function onRetST_VIP_OPEN_REWARD(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int;
         switch((_loc4_ = int(ByteArrayUtilsForRead.readShort(param1))) - 1)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("GP等级错误");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("没配置");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("玩家不是GP");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("GP等级不够");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("已领取");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("奖励配置错误");
               break;
            case 6:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            case 7:
               PromptControl.getInstance().autoDestroyText("vip等级错误");
               break;
            case 8:
               PromptControl.getInstance().autoDestroyText("vip等级错误");
               break;
            case 9:
               PromptControl.getInstance().autoDestroyText("vip等级错误");
               break;
            case 10:
               PromptControl.getInstance().autoDestroyText("无这个魂解放");
               break;
            case 11:
               PromptControl.getInstance().autoDestroyText("无武魂珠");
               break;
            case 12:
               PromptControl.getInstance().autoDestroyText("未开放魂解");
         }
         if(_loc4_ == 0)
         {
            _loc2_ = new Array({
               "lineId":ServerList.lineId,
               "pid":GameData.me.id.toString(),
               "name":GameData.me.name,
               "time":CommonUtils.getTimeDesc(),
               "server":CommonUtils.getServerDesc(),
               "vip":_loc3_
            });
            ReportLogUtils.send(_loc2_,"receiveVipReward");
            PromptControl.getInstance().autoDestroyText("领取成功");
            ChangeAbilityModule.getInstance().closePanel();
         }
      }
      
      private static function receive_vip_open_data(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1,"count"));
         var _loc7_:Array = [];
         var _loc8_:String = "";
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1,"open_lv"));
            _loc6_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1,"reward_status"));
            _loc7_[_loc5_] = _loc6_;
            _loc8_ += "open_lv:" + _loc5_ + "," + _loc6_ + "|";
            _loc4_++;
         }
         var _loc2_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "vip":GPControl.getInstance().myGPData.vipLevel,
            "count":_loc3_,
            "Desc":_loc8_
         });
         ReportLogUtils.send(_loc2_,"receiveVipDetail");
         GPControl.getInstance().openRewardStatusArr = _loc7_;
         GPControl.getInstance().reset();
      }
   }
}

