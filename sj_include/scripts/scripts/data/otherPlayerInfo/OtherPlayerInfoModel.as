package data.otherPlayerInfo
{
   import data.PlayerData;
   import data.soul.SoulSlotData;
   
   public class OtherPlayerInfoModel
   {
      
      public static var m_instance:OtherPlayerInfoModel;
      
      private var m_role:PlayerData;
      
      private var m_soul:SoulSlotData;
      
      private var m_gettedMedalIds:Array;
      
      private var m_newMedalIds:Array;
      
      private var m_Medal_Point:int;
      
      private var m_sportsTodayScore:int;
      
      private var m_sportsTotalScore:int;
      
      public function OtherPlayerInfoModel()
      {
         super();
         if(Boolean(m_instance))
         {
            throw Error("单例");
         }
         this.m_role = new PlayerData();
         this.m_soul = new SoulSlotData();
         this.m_gettedMedalIds = new Array();
         this.m_newMedalIds = new Array();
      }
      
      public static function getInstance() : OtherPlayerInfoModel
      {
         if(!m_instance)
         {
            m_instance = new OtherPlayerInfoModel();
         }
         return m_instance;
      }
      
      public function saveRole(param1:PlayerData) : void
      {
         this.m_role = param1;
      }
      
      public function saveSoul(param1:SoulSlotData) : void
      {
         this.m_soul = param1;
      }
      
      public function saveGettedMedalIds(param1:Array) : void
      {
         this.m_gettedMedalIds = param1;
      }
      
      public function saveNewMedalIds(param1:Array) : void
      {
         this.m_newMedalIds = param1;
      }
      
      public function saveMedalPoint(param1:int) : void
      {
         this.m_Medal_Point = param1;
      }
      
      public function get role() : PlayerData
      {
         return this.m_role;
      }
      
      public function get soul() : SoulSlotData
      {
         return this.m_soul;
      }
      
      public function get gettedMedalIds() : Array
      {
         return this.m_gettedMedalIds;
      }
      
      public function get newMedalIds() : Array
      {
         return this.m_newMedalIds;
      }
      
      public function get Point() : int
      {
         return this.m_Medal_Point;
      }
      
      public function get sportsTodayScore() : int
      {
         return this.m_sportsTodayScore;
      }
      
      public function set sportsTodayScore(param1:int) : void
      {
         this.m_sportsTodayScore = param1;
      }
      
      public function get sportsTotalScore() : int
      {
         return this.m_sportsTotalScore;
      }
      
      public function set sportsTotalScore(param1:int) : void
      {
         this.m_sportsTotalScore = param1;
      }
   }
}

