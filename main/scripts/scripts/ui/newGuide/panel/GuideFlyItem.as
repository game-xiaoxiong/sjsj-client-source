package ui.newGuide.panel
{
   public class GuideFlyItem
   {
      
      private var m_id:int;
      
      private var m_dir:int;
      
      private var m_myPosition:Boolean;
      
      private var m_delay:int;
      
      private var m_positionH:int;
      
      private var m_positionX:int;
      
      private var m_positionY:int;
      
      public function GuideFlyItem(param1:int, param2:int, param3:Boolean, param4:int, param5:int, param6:int, param7:int)
      {
         super();
         this.m_id = param1;
         this.m_dir = param2;
         this.m_myPosition = param3;
         this.m_delay = param4;
         this.m_positionH = param5;
         this.m_positionX = param6;
         this.m_positionY = param7;
      }
      
      public function get id() : int
      {
         return this.m_id;
      }
      
      public function get position() : Object
      {
         var _loc1_:Object = {};
         _loc1_.x = this.m_positionX;
         _loc1_.y = this.m_positionY;
         _loc1_.h = this.m_positionH;
         return _loc1_;
      }
      
      public function get myPosition() : Boolean
      {
         return this.m_myPosition;
      }
      
      public function get dir() : int
      {
         return this.m_dir;
      }
   }
}

