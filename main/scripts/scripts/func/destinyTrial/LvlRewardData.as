package func.destinyTrial
{
   import data.propData.PropBaseData;
   
   public class LvlRewardData
   {
      
      private var m_lvl:int;
      
      private var m_status:int;
      
      private var m_normalStatus:int;
      
      private var m_rareStatus:int;
      
      private var m_normalList:Vector.<PropBaseData>;
      
      private var m_rareList:Vector.<PropBaseData>;
      
      public function LvlRewardData()
      {
         super();
      }
      
      public function initData(param1:int) : void
      {
         m_status = 2;
         m_normalStatus = 2;
         m_rareStatus = 2;
         m_lvl = param1;
         m_normalList = DestinyTrialControl.getInstance().getLvlRewardCfg(m_lvl,0);
         m_rareList = DestinyTrialControl.getInstance().getLvlRewardCfg(m_lvl,1);
      }
      
      public function get status() : int
      {
         return m_status;
      }
      
      public function get lvl() : int
      {
         return m_lvl;
      }
      
      public function get normalStatus() : int
      {
         return m_normalStatus;
      }
      
      public function get rareStatus() : int
      {
         return m_rareStatus;
      }
      
      public function get normalList() : Vector.<PropBaseData>
      {
         return m_normalList;
      }
      
      public function get rareList() : Vector.<PropBaseData>
      {
         return m_rareList;
      }
      
      public function updateStatus() : void
      {
         this.m_status = getLevelRewardStatus(lvl);
      }
      
      private function getLevelRewardStatus(param1:int) : int
      {
         m_normalStatus = getLevelRewardStatusByType(param1,0);
         if(DestinyTrialControl.getInstance().openType > 0)
         {
            m_rareStatus = getLevelRewardStatusByType(param1,1);
         }
         if(m_normalStatus < m_rareStatus)
         {
            return m_rareStatus;
         }
         return m_normalStatus;
      }
      
      public function getLevelRewardStatusByType(param1:int, param2:int) : int
      {
         var _loc4_:int = 2;
         var _loc3_:Array = DestinyTrialControl.getInstance().lvlRewardList[param2];
         if(_loc3_)
         {
            if(_loc3_[param1])
            {
               return 0;
            }
         }
         if(param2 == 0)
         {
            if(m_normalList.length == 0)
            {
               return 2;
            }
         }
         if(DestinyTrialControl.getInstance().currLvl >= param1 && DestinyTrialControl.getInstance().openType >= param2)
         {
            _loc4_ = 3;
         }
         return _loc4_;
      }
   }
}

