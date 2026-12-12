package data
{
   public class TestResult
   {
      
      private var m_walkable:Boolean;
      
      private var m_value:int;
      
      private var m_ceaseX:Boolean;
      
      private var m_ceaseY:Boolean;
      
      public function TestResult(param1:Boolean, param2:Boolean, param3:int, param4:Boolean)
      {
         super();
         m_walkable = param4;
         m_ceaseX = param1;
         m_ceaseY = param2;
         m_value = param3;
      }
      
      public function get walkable() : Boolean
      {
         return m_walkable;
      }
      
      public function set walkable(param1:Boolean) : void
      {
         m_walkable = param1;
      }
      
      public function get value() : int
      {
         return m_value;
      }
      
      public function set value(param1:int) : void
      {
         m_value = param1;
      }
      
      public function get ceaseX() : Boolean
      {
         return m_ceaseX;
      }
      
      public function set ceaseX(param1:Boolean) : void
      {
         m_ceaseX = param1;
      }
      
      public function get ceaseY() : Boolean
      {
         return m_ceaseY;
      }
      
      public function set ceaseY(param1:Boolean) : void
      {
         m_ceaseY = param1;
      }
   }
}

