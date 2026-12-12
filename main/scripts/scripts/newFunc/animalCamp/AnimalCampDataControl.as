package newFunc.animalCamp
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.utils.ByteArray;
   import func.kingdom.KingdomModule;
   import utils.DateManage;
   
   public class AnimalCampDataControl
   {
      
      private static var m_instance:AnimalCampDataControl;
      
      public static var num:int;
      
      public static var greatnum:int;
      
      public static var showTage:int;
      
      private var m_beastEggList:Array;
      
      public var g_allBeastBag:Array;
      
      public var g_beastBag:Array;
      
      public var g_eggBag:Array;
      
      public var g_otherBag:Array;
      
      private var ChiDataList:Array = [];
      
      public var g_bagNum:int;
      
      public function AnimalCampDataControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
      }
      
      public static function getInstance() : AnimalCampDataControl
      {
         if(!m_instance)
         {
            m_instance = new AnimalCampDataControl();
         }
         return m_instance;
      }
      
      private function initBeastEggCFG() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propBeastEgg");
         m_beastEggList = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["Id"]);
               m_beastEggList[_loc3_] = [_loc2_];
            }
         }
      }
      
      public function getBeastEggById(param1:int) : Object
      {
         if(!m_beastEggList)
         {
            this.initBeastEggCFG();
         }
         if(m_beastEggList[param1])
         {
            return m_beastEggList[param1];
         }
         return null;
      }
      
      public function receiveBuildBag(param1:int, param2:Array) : void
      {
         var _loc4_:PropBaseData = null;
         g_allBeastBag = [];
         g_beastBag = [];
         g_eggBag = [];
         g_otherBag = [];
         g_bagNum = param1;
         for each(var _loc3_:AnimalCampBeastBagData in param2)
         {
            if(_loc3_)
            {
               _loc4_ = GameData.g_propList.getProp(_loc3_.id);
               if(_loc4_)
               {
                  _loc4_.curHeapNum = _loc3_.num;
                  if(_loc3_.qualityId)
                  {
                     _loc4_.quality = _loc3_.qualityId;
                  }
                  _loc4_.specId = _loc3_.index.toString();
                  _loc4_.beastAbility = _loc3_.quality;
                  if(_loc4_.ItemKind1 == 27)
                  {
                     g_allBeastBag[_loc3_.index - 1] = _loc4_;
                     if(_loc4_.ItemKind1 == 27 && _loc4_.ItemKind2 == 187)
                     {
                        g_eggBag.push(_loc4_);
                     }
                     else if(_loc4_.ItemKind1 == 27 && _loc4_.ItemKind2 == 188)
                     {
                        g_beastBag.push(_loc4_);
                     }
                     else if(_loc4_.ItemKind1 == 27 && _loc4_.ItemKind2 == 189)
                     {
                        g_otherBag.push(_loc4_);
                     }
                  }
                  else
                  {
                     g_allBeastBag.push(_loc3_);
                  }
               }
            }
         }
         KingdomModule.getInstance().update();
      }
      
      public function receiveBeastPondData(param1:int, param2:ByteArray, param3:int) : void
      {
         var _loc8_:int = param2.readInt();
         var _loc7_:int = param2.readInt();
         var _loc5_:int = param2.readInt();
         var _loc6_:int = param2.readInt();
         var _loc4_:int = param2.readInt();
         var _loc9_:PropBaseData = GameData.g_propList.getProp(_loc5_);
         if(_loc9_)
         {
            if(_loc6_)
            {
               _loc9_.quality = _loc6_;
            }
            _loc9_.beastAbility = _loc4_;
         }
         if(param3 == GameData.g_id)
         {
            ChiDataList[param1] = [_loc8_,_loc7_,_loc9_];
            KingdomModule.getInstance().update();
         }
      }
      
      public function getTime(param1:int) : int
      {
         var _loc3_:int = DateManage.getInstance().getTime().getTime() / 1000;
         return int(param1 - _loc3_);
      }
      
      public function getChiData(param1:int) : Array
      {
         if(ChiDataList[param1])
         {
            return ChiDataList[param1];
         }
         return null;
      }
      
      public function getBeastMaterialCount(param1:int) : int
      {
         var _loc3_:PropBaseData = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < g_otherBag.length)
         {
            _loc3_ = g_otherBag[_loc2_];
            if(_loc3_ && _loc3_.id == param1)
            {
               return _loc3_.curHeapNum;
            }
            _loc2_++;
         }
         return 0;
      }
      
      public function getBeastData(param1:int) : PropBaseData
      {
         if(g_allBeastBag)
         {
            return g_allBeastBag[param1 - 1];
         }
         return null;
      }
   }
}

