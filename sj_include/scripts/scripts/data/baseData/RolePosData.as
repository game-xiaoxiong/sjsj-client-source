package data.baseData
{
   public class RolePosData
   {
      
      private var m_x:Number = 0;
      
      private var m_y:Number = 0;
      
      private var m_h:Number = 0;
      
      public var moveTime1:int = 0;
      
      public var moveTime2:int = 0;
      
      public var checkHitBlock:Boolean = false;
      
      public var checkHitBlockMove:Array = [0,0,0];
      
      public var checkHitBlockTime:int = 0;
      
      public function RolePosData()
      {
         super();
      }
      
      public function get x() : Number
      {
         return this.m_x;
      }
      
      public function set x(param1:Number) : void
      {
         this.m_x = param1;
      }
      
      public function get y() : Number
      {
         return this.m_y;
      }
      
      public function set y(param1:Number) : void
      {
         this.m_y = param1;
      }
      
      public function get h() : Number
      {
         return this.m_h;
      }
      
      public function set h(param1:Number) : void
      {
         this.m_h = param1;
      }
      
      public function compare(param1:RolePosData) : Boolean
      {
         return this.x == param1.x && this.y == param1.y && this.h == param1.h;
      }
      
      public function toString() : String
      {
         return "(x = " + this.m_x + " y = " + this.m_y + " z = " + this.m_h + ")";
      }
   }
}

