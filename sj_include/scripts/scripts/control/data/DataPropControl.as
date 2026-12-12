package control.data
{
   import common.DefineIk;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.utils.Dictionary;
   
   public class DataPropControl
   {
      
      private static const SPECIAL_ITEMLIST:Array = [12104];
      
      protected var m_dic:Dictionary;
      
      protected var m_curItemNum:int;
      
      protected var m_maxItemNum:int;
      
      public function DataPropControl()
      {
         super();
      }
      
      public function get dic() : Dictionary
      {
         return this.m_dic;
      }
      
      public function get curItemNum() : int
      {
         return this.m_curItemNum;
      }
      
      public function set curItemNum(param1:int) : void
      {
         this.m_curItemNum = param1;
      }
      
      public function get maxItemNum() : int
      {
         return this.m_maxItemNum;
      }
      
      public function set maxItemNum(param1:int) : void
      {
         this.m_maxItemNum = param1;
      }
      
      public function getEmptyStationCount() : int
      {
         return this.m_maxItemNum - this.m_curItemNum;
      }
      
      protected function init() : void
      {
         this.m_dic = new Dictionary();
      }
      
      public function addProp(param1:int, param2:String) : void
      {
         var _loc3_:PropBaseData = GameData.g_goodsList.getItem(param2);
         if(Boolean(_loc3_))
         {
            _loc3_.index = param1;
         }
         this.m_dic[param1] = param2;
      }
      
      public function delProp(param1:int) : void
      {
         delete this.m_dic[param1];
      }
      
      public function getProp(param1:int) : PropBaseData
      {
         return GameData.g_goodsList.getItem(this.m_dic[param1]);
      }
      
      public function clearAllStation() : void
      {
         var _loc1_:String = null;
         for(_loc1_ in this.m_dic)
         {
            delete this.m_dic[_loc1_];
         }
      }
      
      public function getExtraStationWithItem(param1:int, param2:int) : int
      {
         var _loc6_:String = null;
         if(param1 <= 1000)
         {
            return 0;
         }
         if(SPECIAL_ITEMLIST.indexOf(param1) >= 0)
         {
            return 0;
         }
         var _loc3_:PropBaseData = GameData.g_propList.getProp(param1);
         if(_loc3_.ItemKind1 == DefineIk.IK1_ORBMENT_ITEM || _loc3_.ItemKind1 == DefineIk.IK1_UNIFY && (_loc3_.ItemKind2 == DefineIk.IK2_UNIFY_MEAT || _loc3_.ItemKind2 == DefineIk.IK2_UNIFY_STONE) || _loc3_.ItemKind1 == DefineIk.IK1_TOKEN_ATIVITY)
         {
            return 0;
         }
         var _loc4_:int = int(_loc3_.maxHeapNum);
         var _loc5_:int = 0;
         for each(_loc6_ in this.m_dic)
         {
            _loc3_ = GameData.g_goodsList.getItem(_loc6_);
            if(Boolean(_loc3_) && _loc3_.itemId == param1)
            {
               _loc5_ += _loc4_ - _loc3_.curHeapNum;
            }
         }
         if(_loc5_ >= param2)
         {
            return 0;
         }
         return (param2 - _loc5_ + _loc4_ - 1) / _loc4_;
      }
      
      public function checkBagEnoughWithItemVec(param1:Vector.<PropBaseData>) : Boolean
      {
         var _loc2_:Array = [];
         var _loc3_:int = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_.push([param1[_loc3_].itemId,param1[_loc3_].curHeapNum]);
            _loc3_++;
         }
         return this.checkBagEnoughWithItemList(_loc2_);
      }
      
      public function checkBagEnoughWithItemList(param1:Array) : Boolean
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         for each(_loc3_ in param1)
         {
            _loc2_ += this.getExtraStationWithItem(_loc3_[0],_loc3_[1]);
         }
         return this.getEmptyStationCount() >= _loc2_;
      }
   }
}

