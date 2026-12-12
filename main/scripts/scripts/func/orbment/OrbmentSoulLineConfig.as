package func.orbment
{
   import cfg.Global;
   import data.GameData;
   import data.soul.SoulSlotXmlData;
   
   public class OrbmentSoulLineConfig
   {
      
      private static var g_instance:OrbmentSoulLineConfig;
      
      private var m_slotArr:Array;
      
      private var m_levelUpCost:Array;
      
      private var m_hasInitSoulLine:Boolean = false;
      
      public function OrbmentSoulLineConfig()
      {
         super();
      }
      
      public static function getInstance() : OrbmentSoulLineConfig
      {
         if(g_instance == null)
         {
            g_instance = new OrbmentSoulLineConfig();
         }
         return g_instance;
      }
      
      private function initOrbmentSlot() : void
      {
         var _loc3_:Object = null;
         var _loc1_:OneOrbmentSlot = null;
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propOrbmentSlot");
         this.m_slotArr = [];
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc1_ = new OneOrbmentSlot(_loc3_);
               if(this.m_slotArr[_loc1_.soulId])
               {
                  this.m_slotArr[_loc1_.soulId][_loc1_.slot] = _loc1_;
               }
               else
               {
                  this.m_slotArr[_loc1_.soulId] = [];
                  this.m_slotArr[_loc1_.soulId][_loc1_.slot] = _loc1_;
               }
            }
         }
      }
      
      public function getSlotData(param1:int, param2:int) : OneOrbmentSlot
      {
         if(!this.m_slotArr)
         {
            this.initOrbmentSlot();
         }
         if(this.m_slotArr[param1])
         {
            return this.m_slotArr[param1][param2];
         }
         return null;
      }
      
      private function initLevelUpCost() : void
      {
         var _loc3_:Object = null;
         var _loc1_:OneOrbmentSlotLevelUp = null;
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propOrbmentSlotLevelUp");
         this.m_levelUpCost = [];
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc1_ = new OneOrbmentSlotLevelUp(_loc3_);
               this.m_levelUpCost[_loc1_.linkOrder] = _loc1_;
            }
         }
      }
      
      public function getSoulLevelUpCostByLinkOrder(param1:int, param2:int) : Array
      {
         if(!this.m_levelUpCost)
         {
            this.initLevelUpCost();
         }
         if(this.m_levelUpCost[param1])
         {
            return (this.m_levelUpCost[param1] as OneOrbmentSlotLevelUp).getCostArr(param2);
         }
         return null;
      }
      
      public function getSoulLevelUpInfoByLinkOrder(param1:int) : OneOrbmentSlotLevelUp
      {
         if(!this.m_levelUpCost)
         {
            this.initLevelUpCost();
         }
         if(this.m_levelUpCost[param1])
         {
            return this.m_levelUpCost[param1];
         }
         return null;
      }
      
      public function initSoulLine() : void
      {
         var _loc8_:Object = null;
         var _loc9_:int = 0;
         var _loc1_:SoulSlotXmlData = null;
         var _loc4_:Array = null;
         var _loc10_:String = null;
         var _loc3_:Array = null;
         var _loc6_:Object = null;
         var _loc5_:Array = null;
         var _loc7_:int = 0;
         if(m_hasInitSoulLine)
         {
            return;
         }
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propOrbment");
         for each(_loc8_ in _loc2_)
         {
            if(_loc8_ && !(_loc8_ is String))
            {
               _loc9_ = int(_loc8_.SoulID);
               _loc1_ = GameData.g_soulKeyBox.getValue(_loc9_);
               if(_loc1_)
               {
                  _loc4_ = String(_loc8_.Lines).split(";");
                  _loc3_ = [];
                  for each(_loc10_ in _loc4_)
                  {
                     _loc6_ = {};
                     _loc5_ = _loc10_.split(",");
                     _loc6_["lineId"] = int(_loc5_[0]);
                     _loc6_["lineArr"] = [];
                     _loc7_ = 1;
                     while(_loc7_ < _loc5_.length)
                     {
                        (_loc6_["lineArr"] as Array).push(int(_loc5_[_loc7_]));
                        _loc7_++;
                     }
                     _loc3_.push(_loc6_);
                  }
                  _loc1_.setLineArr(_loc3_);
               }
            }
         }
         m_hasInitSoulLine = true;
      }
      
      public function checkSoulCountByIdAndStone(param1:int, param2:Array) : void
      {
      }
   }
}

