package data.propData
{
   import cfg.constCFG;
   import cfg.staticCFG;
   import common.DefineIk;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import utils.HashMap;
   
   public class GoodsList
   {
      
      private const PACKAGE_STR:String = "game.data.GoodsList";
      
      private var m_map:HashMap;
      
      public function GoodsList()
      {
         super();
         this.m_map = new HashMap();
      }
      
      public function deleteItem(param1:String) : void
      {
         this.m_map.remove(param1);
      }
      
      public function addItem(param1:String, param2:PropBaseData) : void
      {
         param2.specId = param1;
         this.m_map.put(param1,param2);
      }
      
      public function getItem(param1:String) : PropBaseData
      {
         return this.m_map.getValue(param1) as PropBaseData;
      }
      
      public function getCountByItemId(param1:int) : int
      {
         var _count:int = 0;
         var checkItem:Function = null;
         var _itemId:int = param1;
         checkItem = function(param1:PropBaseData):void
         {
            if(Boolean(param1) && param1.itemId == _itemId)
            {
               _count += param1.curHeapNum;
            }
         };
         this.m_map.eachValue(checkItem);
         return _count;
      }
      
      public function getAllItemsByItemId(param1:int) : Array
      {
         var _arr:Array = null;
         var checkItem:Function = null;
         var _itemId:int = param1;
         checkItem = function(param1:PropBaseData):void
         {
            if(Boolean(param1) && param1.itemId == _itemId)
            {
               _arr.push(param1);
            }
         };
         _arr = [];
         this.m_map.eachValue(checkItem);
         return _arr;
      }
      
      public function getItemsById(param1:int) : PropBaseData
      {
         var checkItem:Function = null;
         var _itemId:int = param1;
         checkItem = function(param1:PropBaseData):void
         {
            if(Boolean(param1) && param1.itemId == _itemId)
            {
               prop = param1;
            }
         };
         var prop:PropBaseData = null;
         this.m_map.eachValue(checkItem);
         return prop;
      }
      
      public function getAllQuickItems() : Array
      {
         var _arr:Array = null;
         var checkItem:Function = null;
         checkItem = function(param1:PropBaseData):void
         {
            if(Boolean(param1) && param1.ItemKind2 != constCFG.IK2_SOUL)
            {
               if(param1.ItemKind1 != constCFG.IK1_FOOD || staticCFG.checkIsQuickForbidden(param1.itemId) || param1.ItemKind2 == DefineIk.IK2_EXTEND_EXP)
               {
                  return;
               }
               _arr.push(param1);
            }
         };
         _arr = [];
         this.m_map.eachValue(checkItem);
         _arr.sort(this.compare);
         return _arr;
      }
      
      public function getAllSoulItems(param1:Boolean = false) : Array
      {
         var _arr:Array = null;
         var checkItem:Function = null;
         var checkPlayed:Boolean = param1;
         checkItem = function(param1:PropBaseData):void
         {
            var _loc2_:int = 0;
            var _loc3_:SoulSlotData = null;
            if(Boolean(param1) && param1.ItemKind2 == constCFG.IK2_SOUL)
            {
               if(checkPlayed)
               {
                  _loc2_ = 0;
                  while(_loc2_ < 4)
                  {
                     _loc3_ = SoulModel.getInstance().getSoul(_loc2_ + 1);
                     if(Boolean(_loc3_) && Boolean(_loc3_.ball))
                     {
                        if(_loc3_.ball.specId == param1.specId)
                        {
                           return;
                        }
                     }
                     _loc2_++;
                  }
               }
               _arr.push(param1);
            }
         };
         _arr = [];
         this.m_map.eachValue(checkItem);
         _arr.sort(this.compare);
         return _arr;
      }
      
      public function getSoulItemsForChiBi(param1:Function) : Array
      {
         var _arr:Array = null;
         var checkItem:Function = null;
         var _blockFunc:Function = param1;
         checkItem = function(param1:PropBaseData):void
         {
            if(Boolean(param1) && param1.ItemKind2 == constCFG.IK2_SOUL)
            {
               if(param1.soulBallLv < 50 || param1.lockState == 2 || param1.lockState2 != 0 || param1.lockState3 != 0 || param1.veteranOver || param1.stagePayOver)
               {
                  return;
               }
               if(Boolean(_blockFunc(param1)))
               {
                  return;
               }
               _arr.push(param1);
            }
         };
         _arr = [];
         this.m_map.eachValue(checkItem);
         _arr.sort(this.compare);
         return _arr;
      }
      
      public function getSoulItemsForSearch(param1:int) : Array
      {
         var _arr:Array = null;
         var checkItem:Function = null;
         var iLevel:int = param1;
         checkItem = function(param1:PropBaseData):void
         {
            var _loc2_:int = 0;
            var _loc3_:SoulSlotData = null;
            if(Boolean(param1) && param1.ItemKind2 == constCFG.IK2_SOUL)
            {
               if(param1.soulBallLv < iLevel || param1.lockState == 2 || param1.lockState2 != 0 || param1.lockState3 != 0)
               {
                  return;
               }
               _loc2_ = 0;
               while(_loc2_ < 4)
               {
                  _loc3_ = SoulModel.getInstance().getSoul(_loc2_ + 1);
                  if(Boolean(_loc3_) && Boolean(_loc3_.ball))
                  {
                     if(_loc3_.ball.specId == param1.specId)
                     {
                        return;
                     }
                  }
                  _loc2_++;
               }
               _arr.push(param1);
            }
         };
         _arr = [];
         this.m_map.eachValue(checkItem);
         _arr.sort(this.compare);
         return _arr;
      }
      
      private function compare(param1:PropBaseData, param2:PropBaseData) : int
      {
         if(param1.soulBallLv != param1.soulBallLv)
         {
            return param1.soulBallLv - param2.soulBallLv;
         }
         if(param1.quality != param1.quality)
         {
            return param1.quality - param2.quality;
         }
         return param1.itemId - param2.itemId;
      }
      
      public function getAllItems() : Array
      {
         var _loc1_:Array = this.m_map.values();
         _loc1_.sort(this.compare);
         return _loc1_;
      }
   }
}

