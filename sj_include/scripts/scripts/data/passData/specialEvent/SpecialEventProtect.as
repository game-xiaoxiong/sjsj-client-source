package data.passData.specialEvent
{
   import data.passData.PassData;
   
   public class SpecialEventProtect implements IPassSpecialEventData
   {
      
      private var m_npcIdArr:Array;
      
      private var m_protectCount:int;
      
      public function SpecialEventProtect(param1:int)
      {
         super();
         this.m_protectCount = param1;
      }
      
      public function get protectedCount() : int
      {
         return this.m_protectCount;
      }
      
      public function get npcId() : int
      {
         var _loc1_:int = 0;
         while(_loc1_ < this.m_npcIdArr.length)
         {
            if(Boolean(this.m_npcIdArr[_loc1_]))
            {
               return this.m_npcIdArr[_loc1_][0];
            }
            _loc1_++;
         }
         return 0;
      }
      
      public function receiveParam(param1:Array) : void
      {
         this.m_npcIdArr = param1;
      }
      
      public function get type() : int
      {
         return PassData.SPECIAL_EVENT_PROTECT;
      }
   }
}

