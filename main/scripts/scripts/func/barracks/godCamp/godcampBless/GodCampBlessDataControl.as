package func.barracks.godCamp.godcampBless
{
   import func.barracks.godCamp.GodCampControl;
   import utils.DateManage;
   
   public class GodCampBlessDataControl
   {
      
      private static var g_instance:GodCampBlessDataControl;
      
      public static const BLESS_TYPE_CAMP:int = 1;
      
      public static const BLESS_TYPE_ADVENTURE:int = 2;
      
      public static const BLESS_TYPE_PK:int = 3;
      
      public static const BLESS_TYPE_TOWER:int = 4;
      
      public static const BLESS_TYPE_MOMA:int = 5;
      
      public static const BLESS_TYPE_BINGUI:int = 6;
      
      private var m_blessLevelArr:Array;
      
      private var m_blessEnergyArr:Array;
      
      private var m_blessBuffArr:Array;
      
      private var m_blessPrayArr:Array;
      
      private var m_blessChargeTime:int;
      
      public function GodCampBlessDataControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         m_blessEnergyArr = [0,0,0,0,0,0,0];
         m_blessLevelArr = [0,0,0,0,0,0,0];
      }
      
      public static function getInstance() : GodCampBlessDataControl
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new GodCampBlessDataControl();
         return g_instance;
      }
      
      public function get blessChargeTime() : int
      {
         return m_blessChargeTime;
      }
      
      public function set blessChargeTime(param1:int) : void
      {
         m_blessChargeTime = param1;
      }
      
      public function get blessPrayArr() : Array
      {
         return m_blessPrayArr;
      }
      
      public function set blessPrayArr(param1:Array) : void
      {
         m_blessPrayArr = param1;
      }
      
      public function get blessBuffArr() : Array
      {
         return m_blessBuffArr;
      }
      
      public function set blessBuffArr(param1:Array) : void
      {
         m_blessBuffArr = param1;
      }
      
      public function checkHaveBuff(param1:int) : Boolean
      {
         if(m_blessBuffArr[param1] >= 1)
         {
            return true;
         }
         return false;
      }
      
      public function get blessEnergyArr() : Array
      {
         return m_blessEnergyArr;
      }
      
      public function get blessLevelArr() : Array
      {
         return m_blessLevelArr;
      }
      
      public function checkEnergyEnough(param1:int) : Boolean
      {
         var _loc2_:int = GodCampBlessConfigData.getInstance().getItem(param1,1).needPower;
         if(m_blessEnergyArr[param1] >= _loc2_)
         {
            return true;
         }
         return false;
      }
      
      public function checkCanLevelUp(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         if(checkEnergyEnough(param1))
         {
            _loc2_ = int(m_blessLevelArr[param1]);
            if(_loc2_ >= 10)
            {
               return false;
            }
            _loc4_ = _loc2_ + 1 > 10 ? 10 : _loc2_ + 1;
            _loc5_ = GodCampBlessConfigData.getInstance().getItem(param1,_loc4_).levelUpRes;
            _loc6_ = 0;
            while(_loc6_ < _loc5_.length)
            {
               _loc7_ = int(_loc5_[_loc6_]["resId"]);
               _loc3_ = int(_loc5_[_loc6_]["resNum"]);
               if(GodCampControl.getInstance().godCampFuncData.getRes(_loc7_) < _loc3_)
               {
                  return false;
               }
               _loc6_++;
            }
            return true;
         }
         return false;
      }
      
      public function getLevelUpDescHtml(param1:int) : String
      {
         var _loc6_:int = 0;
         var _loc7_:String = null;
         var _loc9_:int = 0;
         var _loc3_:int = 0;
         var _loc8_:String = "升级需要\n\n";
         var _loc2_:int = int(m_blessLevelArr[param1]);
         var _loc4_:int = _loc2_ + 1 > 10 ? 10 : _loc2_ + 1;
         var _loc5_:Array = GodCampBlessConfigData.getInstance().getItem(param1,_loc4_).levelUpRes;
         _loc6_ = 0;
         while(_loc6_ < _loc5_.length)
         {
            _loc7_ = _loc8_;
            _loc9_ = int(_loc5_[_loc6_]["resId"]);
            _loc3_ = int(_loc5_[_loc6_]["resNum"]);
            switch(_loc9_ - 33)
            {
               case 0:
                  _loc7_ += "石料:";
                  break;
               case 1:
                  _loc7_ += "肉块:";
                  break;
               case 3:
                  _loc7_ += "神军石:";
            }
            if(GodCampControl.getInstance().godCampFuncData.getRes(_loc9_) < _loc3_)
            {
               _loc7_ += "<font color=\'#ff0000\'>" + _loc3_ + "</font>";
            }
            else
            {
               _loc7_ += "<font color=\'#ffffff\'>" + _loc3_ + "</font>";
            }
            _loc6_++;
         }
         return _loc7_;
      }
      
      public function checkIsCharged(param1:int = 0) : Boolean
      {
         var _loc2_:int = m_blessChargeTime;
         var _loc3_:int = DateManage.getInstance().getTodayTimeStamp(23,59,59) / 1000;
         if(_loc3_ - _loc2_ < 86400)
         {
            return true;
         }
         return false;
      }
      
      public function getLevelUpCost(param1:int) : Array
      {
         var _loc2_:int = int(m_blessLevelArr[param1]);
         var _loc3_:int = _loc2_ + 1 > 10 ? 10 : _loc2_ + 1;
         return GodCampBlessConfigData.getInstance().getItem(param1,_loc3_).levelUpRes;
      }
      
      public function getBuffExtraReward(param1:int) : Array
      {
         var _loc2_:int = int(m_blessBuffArr[param1]);
         var _loc3_:GodCampBlessConfigDataItem = GodCampBlessConfigData.getInstance().getItem(param1,_loc2_);
         if(_loc3_)
         {
            return _loc3_.effect;
         }
         return [0];
      }
      
      public function checkIsPrayed(param1:int) : Boolean
      {
         if(m_blessPrayArr[param1] >= 1)
         {
            return true;
         }
         return false;
      }
      
      public function checkCanPray() : Boolean
      {
         var _loc1_:int = 0;
         _loc1_ = 1;
         while(_loc1_ <= 6)
         {
            if(checkEnergyEnough(_loc1_) && checkIsPrayed(_loc1_) == false)
            {
               return true;
            }
            _loc1_++;
         }
         return false;
      }
   }
}

