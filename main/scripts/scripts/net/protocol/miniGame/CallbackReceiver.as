package net.protocol.miniGame
{
   import data.GameData;
   import flash.utils.ByteArray;
   import func.miniGame.MiniGameControl;
   import func.miniGame.MiniGameModule;
   import func.miniGame.rank.MiniGameRankData;
   import func.orbment.OrbmentModule;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   
   public class CallbackReceiver
   {
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8271,handlerShowScore);
         Gateway.register(8273,handlerExchange);
         Gateway.register(8275,handlerControlExchange);
         Gateway.register(8281,handlerRankList);
      }
      
      public static function handlerShowScore(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         MiniGameModule.getInstance().miniGameScore = _loc2_;
         MiniGameModule.getInstance().miniGameTodayScore = _loc3_;
      }
      
      public static function handlerExchange(param1:ByteArray) : void
      {
         var _loc5_:String = null;
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc4_:int;
         switch(_loc4_ = int(ByteArrayUtilsForRead.readUnsignedShort(param1)))
         {
            case 0:
               if(_loc2_ % 1000 == 0 && _loc2_ > 0 && _loc2_ < 8000)
               {
                  _loc5_ = "兑换成功，获得" + OrbmentModule.STONE_LIMIT_NAME[int(_loc2_ / 1000)] + "星魂碎片" + _loc3_ + "个";
                  PromptControl.getInstance().autoDestroyText(_loc5_);
               }
               else
               {
                  PromptControl.getInstance().autoDestroyText("兑换成功，物品已进入背包");
               }
               break;
            case 1:
               PromptControl.getInstance().debugText("兑换物品不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("分数不够");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("已达最大兑换次数");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包已满");
         }
      }
      
      public static function handlerControlExchange(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc2_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc4_ = int(ByteArrayUtilsForRead.readShort(param1));
            MiniGameModule.getInstance().exchangeDic[_loc2_] = _loc4_;
            _loc5_++;
         }
         MiniGameControl.getInstance().refreshExchangePanel();
      }
      
      private static function handlerRankList(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc4_:String = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc5_:MiniGameRankData = null;
         var _loc6_:int = 0;
         var _loc2_:MiniGameModule = MiniGameModule.getInstance();
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         _loc2_.myRank = null;
         _loc6_ = 1;
         while(_loc6_ <= _loc3_)
         {
            _loc7_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc4_ = ByteArrayUtilsForRead.readUTF(param1);
            _loc8_ = ByteArrayUtilsForRead.readUnsignedInt(param1) * 10;
            _loc9_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc5_ = new MiniGameRankData();
            _loc5_.rank = _loc6_;
            _loc5_.id = _loc7_;
            _loc5_.name = _loc4_;
            _loc5_.score = _loc8_;
            _loc5_.combo = _loc9_;
            _loc2_.putValue(_loc5_);
            if(_loc4_ == GameData.me.name)
            {
               _loc2_.myRank = _loc5_;
            }
            _loc6_++;
         }
         _loc2_.refreshRankList();
      }
   }
}

