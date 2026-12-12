package data.propData
{
   public class PropBesetData extends PropBaseData
   {
      
      public static const SOCKET_MAX:uint = 3;
      
      public static const SOCKET_RED:uint = 1;
      
      public static const SOCKET_YELLOW:uint = 3;
      
      public static const SOCKET_BLUE:uint = 2;
      
      private var m_gemLevel:uint;
      
      private var m_buyPrice:uint;
      
      private var m_effectId:uint;
      
      private var m_effectValue:uint;
      
      private var m_color:uint;
      
      public function PropBesetData()
      {
         super();
      }
      
      public function get color() : uint
      {
         return this.m_color;
      }
      
      public function set color(param1:uint) : void
      {
         this.m_color = param1;
      }
      
      public function get effectValue() : uint
      {
         return this.m_effectValue;
      }
      
      public function set effectValue(param1:uint) : void
      {
         this.m_effectValue = param1;
      }
      
      public function get effectId() : uint
      {
         return this.m_effectId;
      }
      
      public function set effectId(param1:uint) : void
      {
         this.m_effectId = param1;
      }
      
      public function get buyPrice() : uint
      {
         return this.m_buyPrice;
      }
      
      public function set buyPrice(param1:uint) : void
      {
         this.m_buyPrice = param1;
      }
      
      public function get gemLevel() : uint
      {
         return this.m_gemLevel;
      }
      
      public function set gemLevel(param1:uint) : void
      {
         this.m_gemLevel = param1;
      }
   }
}

