package data.soul
{
   import cfg.Global;
   import flash.utils.Dictionary;
   
   public class SoulAbilityExtend
   {
      
      public static var m_instance:SoulAbilityExtend;
      
      public static var g_rand:int;
      
      public static var g_slot:int;
      
      private static const ATTR:Array = [["MAX_HP",100,1],["ATK",102,2],["DEF",103,3],["CRITICAL",104,6],["PARRY",105,5],["TEN",106,7],["HIT",107,4]];
      
      private var m_dicLength:int;
      
      private var m_dataDic:Dictionary;
      
      public var qualityCfgList:Object;
      
      public function SoulAbilityExtend()
      {
         super();
         if(Boolean(m_instance))
         {
            throw Error("单例");
         }
         this.init();
      }
      
      public static function getInstance() : SoulAbilityExtend
      {
         if(!m_instance)
         {
            m_instance = new SoulAbilityExtend();
         }
         return m_instance;
      }
      
      public function get dicLength() : int
      {
         return this.m_dicLength;
      }
      
      private function init() : void
      {
         this.m_dataDic = new Dictionary();
         this.translateXMLtoAbilityData();
         this.initQualityCFG();
      }
      
      private function translateXMLtoAbilityData() : void
      {
         var _loc2_:Object = null;
         var _loc3_:AbilityData = null;
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propExtendAbility");
         for each(_loc2_ in _loc1_)
         {
            if(!(_loc2_ is String))
            {
               _loc3_ = new AbilityData(_loc2_);
               this.m_dataDic[_loc3_.id] = _loc3_;
               ++this.m_dicLength;
            }
         }
         this.m_dataDic[0] = new AbilityData();
         ++this.m_dicLength;
      }
      
      public function getImproveQualityRate(param1:int) : Number
      {
         var _loc3_:Object = null;
         var _loc4_:Number = NaN;
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propExtendAbilityLevel");
         for each(_loc3_ in _loc2_)
         {
            if(Boolean(_loc3_) && !(_loc3_ is String))
            {
               if(param1 == int(_loc3_["Id"]))
               {
                  _loc4_ = Number(_loc3_["Rate"]);
                  return _loc4_ * 100;
               }
            }
         }
         return 0;
      }
      
      public function getBuffEff(param1:int, param2:int) : int
      {
         var _loc3_:AbilityData = this.getDataByIndex(param1);
         var _loc4_:Array = _loc3_.buffEffect;
         return _loc4_[param2 - 1];
      }
      
      public function getHitEff(param1:int, param2:int) : int
      {
         var _loc3_:AbilityData = this.getDataByIndex(param1);
         var _loc4_:Array = _loc3_.hitEffect;
         return _loc4_[param2 - 1];
      }
      
      public function getDataByIndex(param1:int) : AbilityData
      {
         var _loc2_:int = this.getIdByIndex(param1);
         return this.m_dataDic[_loc2_];
      }
      
      public function getIdByIndex(param1:int) : int
      {
         return param1;
      }
      
      private function initQualityCFG() : void
      {
         this.qualityCfgList = Global.g_ResourcesManager.getResXMLObject("propSkillSlotEnhanceQuality");
      }
      
      public function getAttrNumberAdd(param1:int, param2:int) : Array
      {
         var _loc4_:Object = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:String = null;
         var _loc3_:Array = [];
         for each(_loc4_ in this.qualityCfgList)
         {
            if(Boolean(_loc4_) && !(_loc4_ is String))
            {
               _loc5_ = int(_loc4_["Quality"]);
               if(_loc5_ == param1)
               {
                  _loc6_ = 0;
                  while(_loc6_ < 7)
                  {
                     if(ATTR[_loc6_][1] == param2)
                     {
                        _loc7_ = ATTR[_loc6_][0];
                        return [param2,Number(_loc4_[_loc7_])];
                     }
                     _loc6_++;
                  }
               }
            }
         }
         return null;
      }
   }
}

