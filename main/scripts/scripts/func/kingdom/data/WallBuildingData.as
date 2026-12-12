package func.kingdom.data
{
   import data.GameData;
   import data.propData.PropBaseData;
   import func.kingdom.kingdomAttack.KingdomAttackControl;
   import func.kingdom.kingdomAttack.KingdomAttackReportData;
   
   public class WallBuildingData extends AbsBuildingData
   {
      
      private var m_curSoul:PropBaseData;
      
      private var m_haveSoldierArr:Array;
      
      private var m_duration:int;
      
      private var m_fightSoldierArr:Array;
      
      private var m_tempSoldier:Array;
      
      private var m_camp:int;
      
      private var m_playerName:String = "咕噜肉三分熟";
      
      private var m_pid:int;
      
      private var m_hasReward:Boolean;
      
      private var m_reportArr:Array = [];
      
      private var m_isRevenge:int;
      
      public function WallBuildingData()
      {
         super();
         this.m_buildingId = 6;
         initArr();
      }
      
      public function get isRevenge() : int
      {
         return m_isRevenge;
      }
      
      public function set isRevenge(param1:int) : void
      {
         m_isRevenge = param1;
      }
      
      public function get hasReward() : Boolean
      {
         return m_hasReward;
      }
      
      public function set hasReward(param1:Boolean) : void
      {
         m_hasReward = param1;
      }
      
      public function get reportArr() : Array
      {
         return m_reportArr;
      }
      
      public function set reportArr(param1:Array) : void
      {
         m_reportArr = param1;
      }
      
      public function get pid() : int
      {
         return m_pid;
      }
      
      public function get camp() : int
      {
         return m_camp;
      }
      
      public function set camp(param1:int) : void
      {
         m_camp = param1;
      }
      
      public function get playerName() : String
      {
         return m_playerName;
      }
      
      public function set playerName(param1:String) : void
      {
         m_playerName = param1;
      }
      
      private function initArr() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = KingdomSoldierConfigData.getInstance().getDicLength();
         m_tempSoldier = [];
         m_fightSoldierArr = [];
         m_haveSoldierArr = [];
         _loc1_ = 0;
         while(_loc1_ < _loc2_)
         {
            m_tempSoldier[_loc1_] = 0;
            m_fightSoldierArr[_loc1_] = 0;
            m_haveSoldierArr[_loc1_] = 0;
            _loc1_++;
         }
      }
      
      public function get tempSoldier() : Array
      {
         return m_tempSoldier;
      }
      
      public function get rewardCount() : int
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < m_reportArr.length)
         {
            switch(KingdomAttackControl.getInstance().getReportStatus(m_reportArr[_loc2_] as KingdomAttackReportData) - 1)
            {
               case 0:
               case 2:
                  _loc1_++;
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function set tempSoldier(param1:Array) : void
      {
         m_tempSoldier = param1;
      }
      
      public function get fightSoldierArr() : Array
      {
         return m_fightSoldierArr;
      }
      
      public function set fightSoldierArr(param1:Array) : void
      {
         m_fightSoldierArr = param1;
      }
      
      public function get duration() : int
      {
         return m_duration;
      }
      
      public function set duration(param1:int) : void
      {
         m_duration = param1;
      }
      
      public function get haveSoldierArr() : Array
      {
         return m_haveSoldierArr;
      }
      
      public function set haveSoldierArr(param1:Array) : void
      {
         m_haveSoldierArr = param1;
      }
      
      public function get curSoul() : PropBaseData
      {
         return m_curSoul;
      }
      
      public function set curSoul(param1:PropBaseData) : void
      {
         m_curSoul = param1;
      }
      
      public function receiveExpiditionData(param1:String, param2:Array, param3:Array, param4:int, param5:int, param6:int, param7:int, param8:String, param9:int, param10:int, param11:int) : void
      {
         m_pid = param6;
         if(param6 == GameData.me.id)
         {
            m_curSoul = GameData.g_goodsList.getItem(param1);
         }
         else
         {
            m_curSoul = GameData.g_propList.getProp(param5);
            if(m_curSoul)
            {
               m_curSoul.soulBallLv = param7;
            }
         }
         m_isRevenge = param11;
         m_camp = param10;
         m_playerName = param8;
         m_level = param9;
         m_haveSoldierArr = param2;
         m_fightSoldierArr = param3;
         m_duration = param4;
      }
      
      public function getTotalFightNum() : int
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_tempSoldier.length)
         {
            _loc2_ += m_tempSoldier[_loc1_];
            _loc1_++;
         }
         return _loc2_;
      }
   }
}

