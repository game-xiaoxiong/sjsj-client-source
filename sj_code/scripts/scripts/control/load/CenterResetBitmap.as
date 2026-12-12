package control.load
{
   public class CenterResetBitmap extends ResetBitmap
   {
      
      public static const POS_TYPE_CENTER:int = 0;
      
      public static const POS_TYPE_BOTTOM_CENTER:int = 1;
      
      private var m_x:Number = 0;
      
      private var m_y:Number = 0;
      
      private var m_posType:int;
      
      public function CenterResetBitmap(param1:String = "", param2:int = 1, param3:int = 0)
      {
         this.m_posType = param3;
         super(param1,param2);
      }
      
      override public function set x(param1:Number) : void
      {
         this.m_x = param1;
         this.resetPosition();
      }
      
      override public function get x() : Number
      {
         return this.m_x;
      }
      
      public function get realX() : Number
      {
         return super.x;
      }
      
      override public function set y(param1:Number) : void
      {
         this.m_y = param1;
         this.resetPosition();
      }
      
      override public function get y() : Number
      {
         return this.m_y;
      }
      
      public function get realY() : Number
      {
         return super.y;
      }
      
      override public function resetResource(param1:IProxyMsg) : void
      {
         super.resetResource(param1);
         this.resetPosition();
      }
      
      private function resetPosition() : void
      {
         switch(this.m_posType)
         {
            case POS_TYPE_CENTER:
               super.x = this.m_x - this.width / 2;
               super.y = this.m_y - this.height / 2;
               break;
            case POS_TYPE_BOTTOM_CENTER:
               super.x = this.m_x - this.width / 2;
               super.y = this.m_y - this.height;
               break;
            default:
               super.x = this.m_x;
               super.y = this.m_y;
         }
      }
      
      public function setSize(param1:int, param2:int) : void
      {
         this.width = param1;
         this.height = param2;
         this.resetPosition();
      }
   }
}

