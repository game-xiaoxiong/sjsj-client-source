package func.planttree
{
   import data.GameData;
   import flash.utils.ByteArray;
   import func.specialReward.SpecialRewardControl;
   import utils.ByteArrayUtilsForRead;
   import utils.DateManage;
   
   public class PlantTreeData
   {
      
      private static var m_instance:PlantTreeData;
      
      private var orbment_stone_list_:Array = [1000,2000,3000,4000,5000,6000,7000];
      
      private var m_arrTreeData:Array = [];
      
      private var m_iGold:int;
      
      private var m_iGetTreeNum:int;
      
      private var m_arrGetTreeTime:Array;
      
      private var m_arrGetFruitTime:Array;
      
      private var m_arrOtherTreeData:Array = [];
      
      public function PlantTreeData()
      {
         super();
      }
      
      public static function get instance() : PlantTreeData
      {
         if(m_instance == null)
         {
            m_instance = new PlantTreeData();
         }
         return m_instance;
      }
      
      public function getTreeUINameByIndex(param1:int) : String
      {
         switch(param1 - 1)
         {
            case 0:
               return "KingdomStuff_PlantTree_Power";
            case 1:
               return "KingdomStuff_PlantTree_Gp";
            case 2:
               return "KingdomStuff_PlantTree_Star";
            default:
               return "";
         }
      }
      
      public function getBtnTipByIndex(param1:int) : String
      {
         switch(param1 - 1)
         {
            case 0:
               return "你的好友已种植了神奇树，连续30天每天可领取3000能量，你也要种吗？";
            case 1:
               return "你的好友已种植了神奇树，连续30天每天可领取GP2天，你也要种吗？";
            case 2:
               return "你的好友已种植了神奇树，连续30天每天可领取100星魂碎片，你也要种吗？";
            default:
               return "";
         }
      }
      
      public function getTreeReTrueTipByIndex(param1:int) : String
      {
         switch(param1 - 1)
         {
            case 0:
               return "领取 能量 神奇树成功，快回你的城池看看吧。";
            case 1:
               return "领取 GP 神奇树成功，快回你的城池看看吧。";
            case 2:
               return "领取 星魂 神奇树成功，快回你的城池看看吧。";
            default:
               return "";
         }
      }
      
      public function getTreeLeftDayByIndex(param1:int) : int
      {
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:Date = null;
         var _loc3_:Date = null;
         var _loc5_:Number = NaN;
         var _loc8_:int = 0;
         if(m_arrGetTreeTime != null)
         {
            for each(var _loc7_:Array in m_arrGetTreeTime)
            {
               _loc4_ = int(_loc7_[0]);
               _loc6_ = int(_loc7_[1]);
               if(_loc4_ == param1)
               {
                  _loc2_ = DateManage.getInstance().getTime();
                  _loc3_ = new Date(_loc2_.getFullYear(),_loc2_.getMonth(),_loc2_.getDate(),23,56,56);
                  _loc5_ = 0;
                  _loc5_ = _loc3_.getTime();
                  return int(Math.ceil((_loc5_ / 1000 - _loc6_) / 3600 / 24));
               }
            }
         }
         return 0;
      }
      
      public function getTreeLeftTime(param1:int) : String
      {
         var _loc2_:int = getLeftTime(param1);
         return "剩余时间：" + _loc2_ + "天";
      }
      
      private function getLeftTime(param1:int) : int
      {
         var _loc2_:int = getTreeLeftDayByIndex(param1);
         return int(30 - _loc2_);
      }
      
      public function TreeIsGet(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:Array = this.arrGetTreeTime;
         for each(var _loc5_:Array in _loc3_)
         {
            _loc2_ = int(_loc5_[0]);
            _loc4_ = int(_loc5_[1]);
            if(_loc2_ == param1)
            {
               if(_loc4_ > 0)
               {
                  return true;
               }
               return false;
            }
         }
         return false;
      }
      
      public function getGpTip() : String
      {
         var _loc1_:String = null;
         if(GameData.me.vipStatus == 1)
         {
            _loc1_ = "您的GP天数已延长2天\n明天要再来领取哟！\n（剩余天数：" + getLeftTime(2) + "天）";
         }
         else
         {
            _loc1_ = "恭喜你获得GP体验2天\n明天要记得再来领取哟！\n（剩余天数：" + getLeftTime(2) + "天）";
         }
         return _loc1_;
      }
      
      public function TreeIsGetFruit(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:Boolean = false;
         var _loc3_:Array = this.m_arrGetFruitTime;
         for each(var _loc5_:Array in _loc3_)
         {
            _loc2_ = int(_loc5_[0]);
            _loc4_ = int(_loc5_[1]);
            if(_loc2_ == param1)
            {
               _loc6_ = Boolean(DateManage.getInstance().checkPassedTime(_loc4_,0));
               return !_loc6_;
            }
         }
         return false;
      }
      
      private function onReadTreeData(param1:ByteArray, param2:Array) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         while(_loc3_-- > 0)
         {
            param2.push(ByteArrayUtilsForRead.readInt(param1));
         }
      }
      
      public function isShowTree(param1:Boolean, param2:int) : Boolean
      {
         if(param1)
         {
            return TreeInCityIsShow(param2);
         }
         return isInShowTree(m_arrOtherTreeData,param2);
      }
      
      public function TreeInCityIsShow(param1:int) : Boolean
      {
         var _loc2_:int = this.getLeftTime(param1);
         if(_loc2_ >= 0)
         {
            return true;
         }
         return false;
      }
      
      private function isInShowTree(param1:Array, param2:int) : Boolean
      {
         var _loc4_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc5_:int = 0;
         if(param1)
         {
            if(param1.length >= param2)
            {
               _loc4_ = 0;
               _loc4_ = Number(param1[param2 - 1]);
               if(_loc4_ == 0)
               {
                  return false;
               }
               _loc3_ = 0;
               _loc3_ = Number(DateManage.getInstance().getTime().getTime());
               _loc5_ = (_loc3_ / 1000 - _loc4_) / 3600 / 24;
               if(_loc5_ > 30)
               {
                  return false;
               }
               return true;
            }
         }
         return false;
      }
      
      public function getOrbment() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = int(DateManage.getInstance().getTime().getDay());
         return int(orbment_stone_list_[_loc2_]);
      }
      
      public function getRewardItemId(param1:int) : int
      {
         var _loc2_:int = 0;
         switch(param1 - 1)
         {
            case 0:
               _loc2_ = getOrbment();
               break;
            case 1:
               _loc2_ = 22;
               break;
            case 2:
               _loc2_ = 5;
         }
         return _loc2_;
      }
      
      public function isCanGetTree() : Boolean
      {
         if(m_iGold >= m_iGetTreeNum * 100 + 100)
         {
            return true;
         }
         return false;
      }
      
      public function isCanTree(param1:int) : Boolean
      {
         switch(param1 - 1)
         {
            case 0:
               if(m_iGold >= 100)
               {
                  return true;
               }
               break;
            case 1:
               if(m_iGold >= 300)
               {
                  return true;
               }
               break;
            case 2:
               if(m_iGold >= 600)
               {
                  return true;
               }
         }
         return false;
      }
      
      private function onShowNumTip() : void
      {
         var _loc1_:int = Math.min(m_iGold,300);
         var _loc3_:int = _loc1_ / 100;
         var _loc2_:int = _loc3_ - m_iGetTreeNum;
         SpecialRewardControl.getInstance().updateCount(19,_loc2_);
      }
      
      public function getPlayerData(param1:int, param2:ByteArray) : void
      {
         if(param1 == GameData.g_id || param1 == 0)
         {
            m_arrTreeData = [];
            onReadTreeData(param2,m_arrTreeData);
         }
         else
         {
            m_arrOtherTreeData = [];
            onReadTreeData(param2,m_arrOtherTreeData);
         }
      }
      
      public function get iGold() : int
      {
         return m_iGold;
      }
      
      public function get arrGetTreeTime() : Array
      {
         return m_arrGetTreeTime;
      }
      
      public function getTreeData(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         m_iGold = ByteArrayUtilsForRead.readInt(param1);
         m_iGetTreeNum = ByteArrayUtilsForRead.readInt(param1);
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         m_arrGetTreeTime = [];
         while(_loc2_-- > 0)
         {
            _loc3_ = [];
            _loc3_.push(ByteArrayUtilsForRead.readInt(param1));
            _loc3_.push(ByteArrayUtilsForRead.readInt(param1));
            m_arrGetTreeTime.push(_loc3_);
         }
         _loc2_ = int(ByteArrayUtilsForRead.readInt(param1));
         m_arrGetFruitTime = [];
         while(_loc2_-- > 0)
         {
            _loc3_ = [];
            _loc3_.push(ByteArrayUtilsForRead.readInt(param1));
            _loc3_.push(ByteArrayUtilsForRead.readInt(param1));
            m_arrGetFruitTime.push(_loc3_);
         }
         PlantTreeControll.instance.updateTreePanel();
      }
   }
}

