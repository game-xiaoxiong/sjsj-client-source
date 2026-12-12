package data
{
   public class SceneDropItemData implements IDisplayData
   {
      
      private var m_gid:int;
      
      public var actId:int;
      
      public var itemId:int;
      
      public var state:int = 0;
      
      public var curCount:int = 0;
      
      public var dropType:int;
      
      public var pickUpSoulId:int;
      
      public var owner:int;
      
      private var m_x:int;
      
      private var m_y:int;
      
      private var m_h:int;
      
      public var picked:Boolean;
      
      public var name:String;
      
      private var m_isDead:Boolean;
      
      public function SceneDropItemData()
      {
         super();
      }
      
      public function get id() : int
      {
         return this.m_gid;
      }
      
      public function set id(param1:int) : void
      {
         this.m_gid = param1;
      }
      
      public function get HP() : Number
      {
         return 0;
      }
      
      public function set HP(param1:Number) : void
      {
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
      
      public function get isDead() : Boolean
      {
         return this.m_isDead;
      }
      
      public function set isDead(param1:Boolean) : void
      {
         this.m_isDead = param1;
      }
      
      public function get xRange() : int
      {
         return 0;
      }
      
      public function set xRange(param1:int) : void
      {
      }
      
      public function get yRange() : int
      {
         return 0;
      }
      
      public function set yRange(param1:int) : void
      {
      }
   }
}

