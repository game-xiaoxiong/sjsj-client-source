package net.protocol.DragonCity
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.geom.Point;
   import flash.utils.ByteArray;
   import func.kingdom.KingdomModule;
   import func.kingdom.citybackGround.CityBGData;
   import func.rewardBubble.RewardBubbleControl;
   import net.Gateway;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   
   public class DragonCallBack
   {
      
      private static const isOpen:Boolean = false;
      
      public function DragonCallBack()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
      }
      
      private static function onDinosaurReward(param1:ByteArray) : void
      {
         var _loc6_:String = null;
         var _loc9_:String = null;
         var _loc3_:int = 0;
         var _loc8_:PropBaseData = null;
         var _loc7_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readShort(param1));
         if(_loc7_ == 0)
         {
            _loc6_ = "未使用龙兵卡，无法获得额外奖励：";
            _loc9_ = "太遗憾了";
         }
         else
         {
            _loc6_ = "使用龙兵卡，本次获得奖励：";
            _loc9_ = "太棒了";
         }
         var _loc4_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc6_,"系统提示",3);
         _loc4_.yesLabel = _loc9_;
         if(_loc7_ > 3)
         {
            _loc7_ -= 2;
            _loc4_.tipContent = "你的仓库满了";
         }
         var _loc2_:Array = [30059,34,33];
         _loc3_ = 1;
         while(_loc3_ <= 3)
         {
            _loc8_ = GameData.g_propList.getProp(_loc2_[_loc3_ - 1]);
            if(_loc3_ != 1)
            {
               _loc8_.curHeapNum = _loc5_;
            }
            if(_loc7_ == _loc3_)
            {
               _loc4_.pustProp(_loc8_,true);
            }
            else
            {
               _loc4_.pustProp(_loc8_,false);
            }
            _loc3_++;
         }
         PromptWindowControl.getInstance().prompt(_loc4_);
         if(_loc7_ > 0)
         {
            RewardBubbleControl.getInstance().addBubble(_loc2_[_loc7_ - 1],_loc7_ == 1 ? 1 : _loc5_,new Point(400 + 40 * _loc7_,278));
         }
      }
      
      private static function onTrainResult(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         PromptControl.getInstance().autoDestroyText("驯龙失败");
         switch(_loc2_ - 2)
         {
            case 0:
               PromptControl.getInstance().debugText("没有这种恐龙");
               break;
            case 1:
               PromptControl.getInstance().debugText("恐龙数量不够");
               break;
            case 2:
               PromptControl.getInstance().debugText("背包已满");
               break;
            case 3:
               PromptControl.getInstance().debugText("肉块不足");
         }
      }
      
      private static function onCrackResult(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         PromptControl.getInstance().autoDestroyText("砸蛋失败");
         switch(_loc2_ - 1)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("你的蛋不够");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("锤子不够了");
         }
      }
      
      private static function onReceiveCrackEgg(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc9_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc2_:Array = [];
         _loc7_ = 0;
         while(_loc7_ < _loc3_)
         {
            _loc8_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            if(_loc8_ <= 4)
            {
               _loc6_ = int(ByteArrayUtilsForRead.readInt(param1));
               _loc2_.push(_loc6_);
            }
            _loc7_++;
         }
         var _loc10_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc4_ = _loc10_ * 10000;
         _loc5_ = int(ByteArrayUtilsForRead.readInt(param1));
      }
      
      private static function onConditionFailed(param1:ByteArray) : void
      {
         var _loc4_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         if(_loc3_ == 101)
         {
            _loc4_ = "你还没有收复城池，无法获得龙蛋";
            _loc2_ = new PromptMsgCanCallBack(_loc4_,"系统提示",3,onGoRecover);
            _loc2_.yesLabel = "现在就去";
            _loc2_.tipContent = "收复城池后更有丰厚奖励哦";
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
      }
      
      private static function onGoRecover() : void
      {
         KingdomModule.getInstance().openPanel();
      }
      
      private static function onReceiveWolongPass(param1:ByteArray) : void
      {
         ByteArrayUtilsForRead.readUnsignedInt(param1);
         ByteArrayUtilsForRead.readShort(param1);
      }
      
      private static function onReceivePickRet(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
            case 1:
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("捡蛋失败");
               PromptControl.getInstance().debugText("你已经捡过他的蛋了");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("捡蛋失败");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("捡蛋失败");
               PromptControl.getInstance().debugText("次数已达上限");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("捡蛋失败");
               PromptControl.getInstance().debugText("你捡的是自己的蛋！");
         }
      }
      
      private static function getFriendArr(param1:ByteArray) : Array
      {
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:Array = [];
         var _loc4_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc2_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc6_ = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
            if(_loc6_ == 1)
            {
               _loc3_.push(_loc2_);
            }
            _loc5_++;
         }
         return _loc3_;
      }
      
      private static function getPassArr(param1:ByteArray) : Array
      {
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:Array = [];
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc2_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc6_ = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
            if(_loc6_ == 1)
            {
               _loc4_.push(_loc2_ - 1);
            }
            _loc5_++;
         }
         return _loc4_;
      }
      
      private static function onReceiveDragonData(param1:ByteArray) : void
      {
         var _loc6_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:Array = getFriendArr(param1);
         var _loc7_:Array = getDragonCountArr(param1);
         var _loc4_:Array = getHammerCountArr(param1);
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc8_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         CityBGData.instance.drawingCount = _loc8_;
         CityBGData.instance.readData(param1);
      }
      
      private static function getHammerCountArr(param1:ByteArray) : Array
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < 2)
         {
            _loc2_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc4_.push(_loc2_);
            _loc3_++;
         }
         return _loc4_;
      }
      
      private static function getDragonCountArr(param1:ByteArray) : Array
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:Array = [];
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc5_.push(_loc3_);
            _loc4_++;
         }
         return _loc5_;
      }
      
      private static function onGetReward(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
      }
      
      private static function onHammandRes(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("开始修筑");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("修筑的城池不存在");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("修筑的城池还在修筑中，等修筑完成后才可以再次修筑");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("该城池已经修筑完成了");
               break;
            case 7:
               PromptControl.getInstance().autoDestroyText("需要的石料不足");
               break;
            case 8:
               PromptControl.getInstance().autoDestroyText("修筑的次数超出范围了");
         }
      }
      
      private static function onGetHammandRewadRes(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("领取的奖励不存在哦");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("不能领到奖励");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("背包满了，整理背包再来领取哦");
               break;
            case 6:
               PromptControl.getInstance().autoDestroyText("领取的类型不存在");
         }
      }
   }
}

