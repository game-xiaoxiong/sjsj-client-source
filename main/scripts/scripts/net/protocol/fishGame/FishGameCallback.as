package net.protocol.fishGame
{
   import flash.utils.ByteArray;
   import func.yuanxiao.YuanXiaoControl;
   import func.yuanxiao.YuanXiaoData;
   import func.zhenZhangLiao.ZhenZhangLiaoControl;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   
   public class FishGameCallback
   {
      
      public function FishGameCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8417,onFishGameData);
         Gateway.register(8421,onFinishPass);
         Gateway.register(8419,onBuyTool);
      }
      
      private static function onBuyTool(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         YuanXiaoControl.getInstance().onStartGameResult(_loc2_);
      }
      
      private static function onFinishPass(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         if(_loc2_ == -5 || _loc2_ == -6)
         {
            PromptControl.getInstance().autoDestroyText(_loc2_ == -5 ? "请先开始游戏，本次未扣次数" : "校验失败，未能通关，本次未扣次数");
            YuanXiaoControl.getInstance().onEndGame();
            return;
         }
         if(_loc2_ == 0)
         {
            PromptControl.getInstance().autoDestroyText(YuanXiaoData.getInstance().getFinishRewardText());
            YuanXiaoControl.getInstance().onEndGame();
         }
         if(_loc2_ == -1)
         {
            PromptControl.getInstance().autoDestroyText("数据错误");
            YuanXiaoControl.getInstance().onEndGame();
         }
         if(_loc2_ == -2)
         {
            PromptControl.getInstance().autoDestroyText("次数已达上限制");
            YuanXiaoControl.getInstance().onEndGame();
         }
         if(_loc2_ == -3)
         {
            PromptControl.getInstance().autoDestroyText("积分不够，未能通关");
            YuanXiaoControl.getInstance().onEndGame();
         }
         if(_loc2_ == -4)
         {
            PromptControl.getInstance().autoDestroyText("背包已满");
            YuanXiaoControl.getInstance().onEndGame();
         }
         if(_loc2_ > 0 && _loc2_ < 100)
         {
            YuanXiaoControl.getInstance().onStartNextPass();
         }
         else if(_loc2_ > 100)
         {
            YuanXiaoData.getInstance().iEndPass = _loc2_ - 100;
            YuanXiaoControl.getInstance().onEndGame();
         }
      }
      
      private static function onFishGameData(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         YuanXiaoData.getInstance().onGetSeverData(_loc3_,_loc2_,_loc4_);
         ZhenZhangLiaoControl.getInstance().updatePanel();
      }
   }
}

