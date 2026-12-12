package control.mall
{
   import cfg.Global;
   import flash.utils.Dictionary;
   import utils.DateManage;
   
   public class MallDataControl
   {
      
      private static var g_gpCountSpecialItem:Array;
      
      private static var g_instance:MallDataControl;
      
      public static const TabRecommend:int = 1;
      
      public static const TabForge:int = 2;
      
      public static const TabProps:int = 3;
      
      public static const TabTongBi:int = 4;
      
      public static const TabDianquan:int = 5;
      
      public static const TabSearch:int = 8;
      
      public static const SPECIAL_NULL:int = 0;
      
      public static const SPECIAL_CHARGE:int = 1;
      
      public static const SPECIAL_GP:int = 2;
      
      public static const SPECIAL_DISCOUNT:int = 6;
      
      public static const LUCKMANAGER_GP:int = 4;
      
      public static const SPECIAL_PREASENT:int = 7;
      
      public static const SPECIAL_CONSUME:int = 8;
      
      public static const WUSHUANG:int = 10;
      
      public static const SPECIAL_QUAN:int = 11;
      
      private var m_specialBuyCntDic:Dictionary;
      
      private var m_BuyCntDic:Dictionary;
      
      private var m_all:Array;
      
      private var m_rank:Array;
      
      private var m_itemToMallData:Array;
      
      private var m_specialArr:Array;
      
      private var m_specialArrForItemId:Array;
      
      private var m_seasonDiscountGroup:Array = [];
      
      public function MallDataControl()
      {
         super();
         if(Boolean(g_instance))
         {
            throw Error("单例");
         }
         this.init();
      }
      
      public static function get GP_COUNT_SPECIAL_ITEM() : Array
      {
         if(!g_gpCountSpecialItem)
         {
            g_gpCountSpecialItem = [];
         }
         return g_gpCountSpecialItem;
      }
      
      public static function getInstance() : MallDataControl
      {
         if(!g_instance)
         {
            g_instance = new MallDataControl();
         }
         return g_instance;
      }
      
      public function resetSpecialBuyCnt(param1:int, param2:int) : void
      {
         this.m_specialBuyCntDic[param1] = param2;
      }
      
      public function getSpecialBuyCnt(param1:int) : int
      {
         if(this.m_specialBuyCntDic[param1] == null)
         {
            return 0;
         }
         return this.m_specialBuyCntDic[param1];
      }
      
      public function resetBuyCnt(param1:int, param2:int) : void
      {
         this.m_BuyCntDic[param1] = param2;
      }
      
      public function getBuyCnt(param1:int) : int
      {
         if(this.m_BuyCntDic[param1] == null)
         {
            return 0;
         }
         return this.m_BuyCntDic[param1];
      }
      
      private function init() : void
      {
         this.m_itemToMallData = [];
         this.m_rank = new Array(5);
         this.initList();
         this.m_specialBuyCntDic = new Dictionary();
         this.m_BuyCntDic = new Dictionary();
      }
      
      private function initList() : void
      {
         this.m_all = [];
         this.m_specialArr = [];
         this.m_specialArrForItemId = [];
         this.parseToMall();
      }
      
      public function getSeasonDiscountArr(param1:int) : Vector.<DiscountMallData>
      {
         return this.m_seasonDiscountGroup[param1] as Vector.<DiscountMallData>;
      }
      
      private function parseSeasonDiscountArr() : void
      {
         var _loc3_:MallData = null;
         var _loc4_:DiscountMallData = null;
         var _loc1_:Array = this.m_specialArr[SPECIAL_DISCOUNT];
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_.length)
         {
            _loc3_ = _loc1_[_loc2_] as MallData;
            _loc4_ = new DiscountMallData(_loc3_);
            if(DateManage.getInstance().getTime().time / 1000 > _loc4_.timeLimit)
            {
            }
            if(this.m_seasonDiscountGroup[_loc4_.group] == null)
            {
               this.m_seasonDiscountGroup[_loc4_.group] = new Vector.<DiscountMallData>();
            }
            this.m_seasonDiscountGroup[_loc4_.group].push(_loc4_);
            _loc2_++;
         }
      }
      
      private function parseToMall() : void
      {
         var _loc2_:Object = null;
         var _loc3_:MallData = null;
         var _loc1_:Object = Global.g_ResourcesManager.namespace1::getResXMLObject("propMall");
         for each(_loc2_ in _loc1_)
         {
            if(!(_loc2_ is String))
            {
               _loc3_ = new MallData(_loc2_);
               this.m_all.push(_loc3_);
               if(_loc3_.specialRule == SPECIAL_NULL || _loc3_.specialRule == WUSHUANG)
               {
                  this.m_itemToMallData[_loc3_.prop.itemId] = _loc3_;
               }
               else
               {
                  if(!this.m_specialArr[_loc3_.specialRule])
                  {
                     this.m_specialArr[_loc3_.specialRule] = [];
                  }
                  if(!this.m_specialArrForItemId[_loc3_.specialRule])
                  {
                     this.m_specialArrForItemId[_loc3_.specialRule] = [];
                  }
                  (this.m_specialArr[_loc3_.specialRule] as Array).push(_loc3_);
                  (this.m_specialArrForItemId[_loc3_.specialRule] as Array)[_loc3_.prop.itemId] = _loc3_;
               }
            }
         }
         this.parseSeasonDiscountArr();
      }
      
      public function getSpecialDataByItemId(param1:int, param2:int) : MallData
      {
         if(Boolean(this.m_specialArrForItemId) && Boolean(this.m_specialArrForItemId[param1]) && Boolean(this.m_specialArrForItemId[param1][param2]))
         {
            return this.m_specialArrForItemId[param1][param2];
         }
         return null;
      }
      
      public function getSpecialArr(param1:int) : Array
      {
         return this.m_specialArr[param1];
      }
      
      public function getAllProp() : Array
      {
         return this.m_all;
      }
      
      public function getMallDataByIndex(param1:int) : MallData
      {
         var _loc2_:MallData = null;
         for each(_loc2_ in this.m_all)
         {
            if(_loc2_.index == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getMallDataByPropId(param1:int) : MallData
      {
         var _loc2_:MallData = null;
         for each(_loc2_ in this.m_all)
         {
            if(_loc2_.prop.itemId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getMallDataIndexByName(param1:String, param2:Array) : Array
      {
         var _loc4_:MallData = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc3_:int = int(DateManage.getInstance().getTime().time / 1000);
         var _loc5_:Array = [];
         var _loc6_:Array = [];
         for each(_loc4_ in this.m_all)
         {
            if(_loc4_.prop.name.indexOf(param1) != -1)
            {
               _loc7_ = 0;
               while(_loc7_ < param2.length)
               {
                  _loc8_ = int(param2[_loc7_]);
                  if(_loc4_.index == _loc8_)
                  {
                     if(_loc4_.startTime == 0 && _loc4_.endTime == 0 || _loc3_ >= _loc4_.startTime && _loc3_ < _loc4_.endTime)
                     {
                        _loc5_.push(_loc4_.index);
                     }
                  }
                  _loc7_++;
               }
            }
         }
         return this.getUnique(_loc5_);
      }
      
      private function getUnique(param1:Array) : Array
      {
         var _loc4_:int = 0;
         var _loc2_:Array = param1.slice(0);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_ = _loc3_ + 1;
            while(_loc4_ < _loc2_.length)
            {
               if(_loc2_[_loc4_] == _loc2_[_loc3_])
               {
                  _loc2_.splice(_loc4_,1);
               }
               else
               {
                  _loc4_++;
               }
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function getMallDataById(param1:int) : MallData
      {
         return this.m_itemToMallData[param1];
      }
      
      public function getMallDataByIdAndMoney(param1:int, param2:int) : MallData
      {
         var _loc3_:MallData = null;
         for each(_loc3_ in this.m_all)
         {
            if(_loc3_.prop.itemId == param1 && _loc3_.sellState == param2)
            {
               return _loc3_;
            }
         }
         return null;
      }
   }
}

namespace namespace1 = "control.load:IBitmapDataHolder";
