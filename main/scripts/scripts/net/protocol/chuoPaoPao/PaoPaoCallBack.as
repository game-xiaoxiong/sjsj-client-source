package net.protocol.chuoPaoPao
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.chuoPaoPao.ChuoPaoPaoControl;
   import net.Gateway;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class PaoPaoCallBack
   {
      
      private static var _str:String;
      
      public function PaoPaoCallBack()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8409,onData);
         Gateway.register(8407,onReward);
      }
      
      private static function onReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc3_:String = ByteArrayUtilsForRead.readUTF(param1);
         ChuoPaoPaoControl.getInstance().isWaitRewardProtocal = false;
         switch(_loc4_.toString())
         {
            case "-1":
               _str = "已参与";
               PromptControl.getInstance().debugText("已参与");
               ChuoPaoPaoControl.getInstance().closePanel();
               break;
            case "-2":
               _str = "未开启";
               PromptControl.getInstance().debugText("未开启");
               openRuleBreakDialog();
               break;
            case "-3":
               _str = "奖励不合法";
               PromptControl.getInstance().debugText("奖励不合法");
               openRuleBreakDialog();
            case "-5":
               PromptControl.getInstance().autoDestroyText("背包满");
               closePanel();
               break;
            case "-4":
               _str = "超过奖励";
               PromptControl.getInstance().debugText("超过奖励");
               openRuleBreakDialog();
               break;
            case "2":
               _str = "物品不存在";
               PromptControl.getInstance().debugText("物品不存在");
               openRuleBreakDialog();
               break;
            case "0":
               ChuoPaoPaoControl.getInstance().openResultPanel();
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "uid":GameData.me.id,
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "reward":_loc3_
               });
               ReportLogUtils.send(_loc2_,"ChuoPaoPaoReward");
         }
         if(_loc4_ != 0)
         {
         }
      }
      
      private static function openRuleBreakDialog() : void
      {
         var _loc2_:String = "非常抱歉\n你好像使用了一些黑魔法破坏了游戏的规则，当次奖励无效\n";
         var _loc1_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc2_ + _str,"",3);
         _loc1_.yesLabel = "我下次不敢了";
         _loc1_.noLabel = "冤枉啊";
         _loc1_.yesCallBack = closePanel;
         _loc1_.noCallBack = closePanel;
         PromptWindowControl.getInstance().prompt(_loc1_);
      }
      
      private static function closePanel() : void
      {
         ChuoPaoPaoControl.getInstance().closePanel();
      }
      
      private static function onData(param1:ByteArray) : void
      {
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         ChuoPaoPaoControl.getInstance().receiveDataNew(_loc4_,_loc2_,_loc5_,_loc3_);
      }
   }
}

