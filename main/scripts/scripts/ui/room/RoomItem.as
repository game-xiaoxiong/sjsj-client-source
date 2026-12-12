package ui.room
{
   public class RoomItem
   {
      
      private var m_type:int;
      
      private var m_roomName:String;
      
      private var m_serialNumber:int;
      
      private var m_hasPassword:Boolean;
      
      private var m_curCount:int;
      
      private var m_maxCount:int;
      
      private var m_roomState:int;
      
      private var m_ownerName:String;
      
      private var m_audienceNum:int;
      
      private var m_maxAudienceNum:int;
      
      private var m_roomVeteranReturn:int;
      
      public function RoomItem(param1:int, param2:String, param3:Boolean, param4:int, param5:int, param6:int, param7:int, param8:String = "", param9:int = 0, param10:int = 0, param11:int = 0)
      {
         super();
         trace("创建roomItem:type[",param1,"]name[",param2,"]hasPassword[",param3,"]curCount[",param4,"]maxCount[",param5,"]roomState[",param6,"]serialNumber[",param7,"]");
         this.m_type = param1;
         this.m_serialNumber = param7;
         this.m_roomName = param2;
         this.m_roomVeteranReturn = param9;
         this.m_hasPassword = param3;
         this.m_curCount = param4;
         this.m_maxCount = param5;
         this.m_roomState = param6;
         this.m_ownerName = param8;
         this.m_audienceNum = param10;
         this.m_maxAudienceNum = param11;
      }
      
      public function get maxAudienceNum() : int
      {
         return m_maxAudienceNum;
      }
      
      public function get audienceNum() : int
      {
         return m_audienceNum;
      }
      
      public function get ownerName() : String
      {
         return m_ownerName;
      }
      
      public function get type() : int
      {
         return this.m_type;
      }
      
      public function get roomName() : String
      {
         return this.m_roomName;
      }
      
      public function get roomVeteranReturn() : int
      {
         return this.m_roomVeteranReturn;
      }
      
      public function get serialNumber() : int
      {
         return this.m_serialNumber;
      }
      
      public function get hasPassword() : Boolean
      {
         return this.m_hasPassword;
      }
      
      public function get curCount() : int
      {
         return this.m_curCount;
      }
      
      public function get maxCount() : int
      {
         return this.m_maxCount;
      }
      
      public function get roomState() : int
      {
         return this.m_roomState;
      }
      
      public function get showWeight() : int
      {
         if(this.m_roomState == 0)
         {
            if(this.m_curCount == this.m_maxCount)
            {
               return 1;
            }
            if(this.m_curCount + 1 != this.m_maxCount)
            {
               return this.m_maxCount - this.m_curCount;
            }
            return this.m_maxCount;
         }
         return 0;
      }
   }
}

