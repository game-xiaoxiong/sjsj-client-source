package data.weaponSystem
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropFitData;
   import flash.utils.Dictionary;
   
   public class WeaponStarUpConfigData
   {
      
      private static var g_instance:WeaponStarUpConfigData;
      
      private const XML_NAME:String = "propAwakeUpRule";
      
      private var m_dic:Dictionary = new Dictionary();
      
      private var m_length:int = 0;
      
      private var m_dicToSoul:Dictionary;
      
      public function WeaponStarUpConfigData()
      {
         var _loc1_:Object = null;
         var _loc2_:Object = null;
         var _loc3_:WeaponStarUpConfigDataItem = null;
         super();
         if(Boolean(g_instance))
         {
            throw Error("单例");
         }
         _loc1_ = Global.g_ResourcesManager.getResXMLObject(this.XML_NAME);
         if(!_loc1_)
         {
            throw Error("升星配置不存在");
         }
         for each(_loc2_ in _loc1_)
         {
            if(Boolean(_loc2_) && !(_loc2_ is String))
            {
               _loc3_ = new WeaponStarUpConfigDataItem(_loc2_);
               this.pushDataItem(_loc3_);
            }
         }
         this.m_dicToSoul = new Dictionary();
      }
      
      private static function addBallList(param1:Dictionary, param2:Dictionary = null) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:* = undefined;
         var _loc7_:PropFitData = null;
         if(param2 != null)
         {
            _loc3_ = 0;
            _loc4_ = 0;
            _loc5_ = 0;
            for(_loc6_ in param2)
            {
               if(param2[_loc6_] != 0)
               {
                  _loc7_ = GameData.g_propList.getProp(param2[_loc6_]) as PropFitData;
                  _loc3_ += _loc7_.extraAtk;
                  _loc4_ += _loc7_.extraHit;
                  _loc5_ += _loc7_.extraCrit;
               }
            }
            param1["ATK"] += _loc3_;
            param1["HIT"] += _loc4_;
            param1["CRIT"] += _loc5_;
         }
      }
      
      public static function getInstance() : WeaponStarUpConfigData
      {
         if(Boolean(g_instance))
         {
            return g_instance;
         }
         g_instance = new WeaponStarUpConfigData();
         return g_instance;
      }
      
      public function pushDataItem(param1:WeaponStarUpConfigDataItem) : void
      {
         if(this.m_dic[param1.soulId] == null)
         {
            this.m_dic[param1.soulId] = [];
            this.m_dic[param1.soulId][param1.level] = param1;
         }
         else
         {
            this.m_dic[param1.soulId][param1.level] = param1;
         }
         ++this.m_length;
      }
      
      public function calTotalAttr(param1:int = 10045, param2:int = 5, param3:Dictionary = null) : Dictionary
      {
         var _loc6_:WeaponStarUpConfigDataItem = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:PropFitData = null;
         var _loc4_:Dictionary = new Dictionary();
         _loc4_["ATK"] = 0;
         _loc4_["HIT"] = 0;
         _loc4_["CRIT"] = 0;
         if(param2 == 5)
         {
            param3 = null;
         }
         if(Boolean(this.m_dicToSoul[param1 + "," + param2]))
         {
            _loc4_["ATK"] = this.m_dicToSoul[param1 + "," + param2]["ATK"];
            _loc4_["HIT"] = this.m_dicToSoul[param1 + "," + param2]["HIT"];
            _loc4_["CRIT"] = this.m_dicToSoul[param1 + "," + param2]["CRIT"];
            addBallList(_loc4_,param3);
            return _loc4_;
         }
         var _loc5_:int = 1;
         while(_loc5_ <= param2)
         {
            _loc6_ = this.getDataByStarLevel(param1,_loc5_);
            _loc7_ = 0;
            while(_loc7_ < _loc6_.upRuleVec.length)
            {
               _loc9_ = _loc6_.upRuleVec[_loc7_] as PropFitData;
               _loc4_["ATK"] += _loc9_.extraAtk;
               _loc4_["HIT"] += _loc9_.extraHit;
               _loc4_["CRIT"] += _loc9_.extraCrit;
               _loc7_++;
            }
            _loc8_ = 0;
            while(_loc8_ < _loc6_.attrOperateVec.length)
            {
               _loc4_["ATK"] += _loc6_.attrOperateVec[_loc8_].atk;
               _loc4_["HIT"] += _loc6_.attrOperateVec[_loc8_].hit;
               _loc4_["CRIT"] += _loc6_.attrOperateVec[_loc8_].crit;
               _loc8_++;
            }
            _loc5_++;
         }
         this.m_dicToSoul[param1 + "," + param2] = new Dictionary();
         this.m_dicToSoul[param1 + "," + param2]["ATK"] = _loc4_["ATK"];
         this.m_dicToSoul[param1 + "," + param2]["HIT"] = _loc4_["HIT"];
         this.m_dicToSoul[param1 + "," + param2]["CRIT"] = _loc4_["CRIT"];
         addBallList(_loc4_,param3);
         return _loc4_;
      }
      
      public function getDataByStarLevel(param1:int, param2:int) : WeaponStarUpConfigDataItem
      {
         if(Boolean(this.m_dic[param1]) && Boolean(this.m_dic[param1][param2]))
         {
            return this.m_dic[param1][param2];
         }
         return null;
      }
      
      public function getDicLength() : int
      {
         return this.m_length;
      }
   }
}

