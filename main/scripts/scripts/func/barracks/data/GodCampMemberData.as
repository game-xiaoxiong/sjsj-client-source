package func.barracks.data
{
   import data.PlayerData;
   import flash.utils.Dictionary;
   
   public class GodCampMemberData
   {
      
      private var m_playerData:PlayerData;
      
      private var m_memberType:int = 0;
      
      private var m_joinTime:int;
      
      private var m_donateValue:int;
      
      private var m_donateToday:int;
      
      private var m_quitTime:int;
      
      private var m_lineStatus:int;
      
      private var m_dataDic:Dictionary;
      
      private var m_godCampId:int;
      
      private var m_totalEnergy:int;
      
      private var m_totalVali:int;
      
      private var m_takedEnergy:int;
      
      private var m_takedVali:int;
      
      private var m_memberTypeChangeTime:int;
      
      private var m_offLineDay:int;
      
      public function GodCampMemberData()
      {
         super();
      }
      
      public function get offLineDay() : int
      {
         return m_offLineDay;
      }
      
      public function set offLineDay(param1:int) : void
      {
         m_offLineDay = param1;
      }
      
      public function get memberTypeChangeTime() : int
      {
         return m_memberTypeChangeTime;
      }
      
      public function set memberTypeChangeTime(param1:int) : void
      {
         m_memberTypeChangeTime = param1;
      }
      
      public function get getEnergy() : int
      {
         return m_totalEnergy - m_takedEnergy;
      }
      
      public function get getVali() : int
      {
         return m_totalVali - m_takedVali;
      }
      
      public function get takedVali() : int
      {
         return m_takedVali;
      }
      
      public function set takedVali(param1:int) : void
      {
         m_takedVali = param1;
      }
      
      public function get takedEnergy() : int
      {
         return m_takedEnergy;
      }
      
      public function set takedEnergy(param1:int) : void
      {
         m_takedEnergy = param1;
      }
      
      public function get totalVali() : int
      {
         return m_totalVali;
      }
      
      public function set totalVali(param1:int) : void
      {
         m_totalVali = param1;
      }
      
      public function get totalEnergy() : int
      {
         return m_totalEnergy;
      }
      
      public function set totalEnergy(param1:int) : void
      {
         m_totalEnergy = param1;
      }
      
      public function get godCampId() : int
      {
         return m_godCampId;
      }
      
      public function set godCampId(param1:int) : void
      {
         m_godCampId = param1;
      }
      
      public function get donateToday() : int
      {
         return m_donateToday;
      }
      
      public function set donateToday(param1:int) : void
      {
         m_donateToday = param1;
      }
      
      public function get donateValue() : int
      {
         return m_donateValue;
      }
      
      public function set donateValue(param1:int) : void
      {
         m_donateValue = param1;
      }
      
      public function get lineStatus() : int
      {
         return m_lineStatus;
      }
      
      public function set lineStatus(param1:int) : void
      {
         m_lineStatus = param1;
      }
      
      public function get dataDic() : Dictionary
      {
         if(m_dataDic == null)
         {
            m_dataDic = new Dictionary();
            m_dataDic[5] = 0;
            m_dataDic[2] = 0;
            m_dataDic[4] = 0;
            m_dataDic[3] = 0;
            m_dataDic[6] = 0;
            m_dataDic[1] = 0;
         }
         return m_dataDic;
      }
      
      public function get quitTime() : int
      {
         return m_quitTime;
      }
      
      public function set quitTime(param1:int) : void
      {
         m_quitTime = param1;
      }
      
      public function get joinTime() : int
      {
         return m_joinTime;
      }
      
      public function set joinTime(param1:int) : void
      {
         m_joinTime = param1;
      }
      
      public function get memberType() : int
      {
         return m_memberType;
      }
      
      public function set memberType(param1:int) : void
      {
         m_memberType = param1;
      }
      
      public function get playerData() : PlayerData
      {
         if(m_playerData == null)
         {
            m_playerData = new PlayerData();
         }
         return m_playerData;
      }
      
      public function set playerData(param1:PlayerData) : void
      {
         m_playerData = param1;
      }
   }
}

