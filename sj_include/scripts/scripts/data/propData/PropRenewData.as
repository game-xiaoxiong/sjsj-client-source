package data.propData
{
   public class PropRenewData extends PropBaseData
   {
      
      private var m_skillID:uint;
      
      private var m_addHP:uint;
      
      private var m_addMP:uint;
      
      private var m_addStr:uint;
      
      private var m_addInt:uint;
      
      private var m_limitation:String;
      
      public function PropRenewData()
      {
         super();
      }
      
      public function get skillID() : uint
      {
         return this.m_skillID;
      }
      
      public function set skillID(param1:uint) : void
      {
         this.m_skillID = param1;
      }
      
      public function get addHP() : uint
      {
         return this.m_addHP;
      }
      
      public function set addHP(param1:uint) : void
      {
         this.m_addHP = param1;
      }
      
      public function get addMP() : uint
      {
         return this.m_addMP;
      }
      
      public function set addMP(param1:uint) : void
      {
         this.m_addMP = param1;
      }
      
      public function get addStr() : uint
      {
         return this.m_addStr;
      }
      
      public function set addStr(param1:uint) : void
      {
         this.m_addStr = param1;
      }
      
      public function get addInt() : uint
      {
         return this.m_addInt;
      }
      
      public function set addInt(param1:uint) : void
      {
         this.m_addInt = param1;
      }
      
      public function get limitation() : String
      {
         return this.m_limitation;
      }
      
      public function set limitation(param1:String) : void
      {
         this.m_limitation = param1;
      }
   }
}

