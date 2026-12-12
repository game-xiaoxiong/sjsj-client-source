package boss.spriter
{
   public class Child
   {
      
      public var piece:Piece;
      
      public var x:Number;
      
      public var y:Number;
      
      public var pivotX:Number = 0;
      
      public var pivotY:Number = 1;
      
      public var scaleX:Number = 0;
      
      public var scaleY:Number = 1;
      
      public var alpha:Number = 1;
      
      protected var m_angle:Number;
      
      protected var m_radian:Number;
      
      public var pixelPivotX:int;
      
      public var pixelPivotY:int;
      
      public function Child()
      {
         super();
      }
      
      public function set angle(param1:Number) : void
      {
         this.m_angle = param1;
         while(this.m_angle <= -180)
         {
            this.m_angle += 360;
         }
         while(this.m_angle > 180)
         {
            this.m_angle -= 360;
         }
         this.m_radian = this.m_angle * Math.PI / 180;
      }
      
      public function get angle() : Number
      {
         return this.m_angle;
      }
      
      public function get radian() : Number
      {
         return this.m_radian;
      }
      
      public function set radian(param1:Number) : void
      {
         this.m_radian = param1;
         while(this.m_radian > Math.PI)
         {
            this.m_radian -= Math.PI * 2;
         }
         while(this.m_radian <= -Math.PI)
         {
            this.m_radian += Math.PI * 2;
         }
         this.m_angle = this.m_radian * 180 / Math.PI;
      }
      
      public function get xmlString() : String
      {
         var _loc1_:String = "                    ";
         if(this.piece == null)
         {
            _loc1_ += this.getBoneString();
         }
         else
         {
            _loc1_ += this.getBitmapString();
         }
         return _loc1_;
      }
      
      private function getBoneString() : String
      {
         var _loc1_:String = "<bone x=\"" + this.x + "\" y=\"" + this.y;
         if(this.m_angle != 0)
         {
            _loc1_ += "\" angle=\"" + this.m_angle;
         }
         if(this.scaleX != 1)
         {
            _loc1_ += "\" scale_x=\"" + this.scaleX;
         }
         if(this.scaleY != 1)
         {
            _loc1_ += "\" scale_y=\"" + this.scaleY;
         }
         if(this.alpha < 1)
         {
            _loc1_ += "\" a=\"" + this.alpha;
         }
         return _loc1_ + "\"/>\r\n";
      }
      
      private function getBitmapString() : String
      {
         var _loc1_:String = "<object folder=\"" + this.piece.folder + "\" file=\"" + this.piece.id + "\" x=\"" + this.x + "\" y=\"" + this.y + "\" pivot_x=\"" + this.pivotX + "\" pivot_y=\"" + this.pivotY;
         if(this.m_angle != 0)
         {
            _loc1_ += "\" angle=\"" + this.m_angle;
         }
         if(this.scaleX != 1)
         {
            _loc1_ += "\" scale_x=\"" + this.scaleX;
         }
         if(this.scaleY != 1)
         {
            _loc1_ += "\" scale_y=\"" + this.scaleY;
         }
         if(this.alpha < 1)
         {
            _loc1_ += "\" a=\"" + this.alpha;
         }
         return _loc1_ + "\"/>\r\n";
      }
   }
}

