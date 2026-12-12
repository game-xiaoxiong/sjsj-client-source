package boss.spriter
{
   public class MainlineChild extends Child
   {
      
      public var name:String;
      
      public function MainlineChild()
      {
         super();
      }
      
      override public function get xmlString() : String
      {
         var _loc1_:String = "name=\"" + this.name + "\" folder=\"" + piece.folder + "\" file=\"" + piece.id + "\" abs_x=\"" + x + "\" abs_y=\"" + y + "\" abs_pivot_x=\"" + pivotX + "\" abs_pivot_y=\"" + pivotY;
         if(m_angle != 0)
         {
            _loc1_ += "\" abs_angle=\"" + m_angle;
         }
         if(scaleX != 1)
         {
            _loc1_ += "\" abs_scale_x=\"" + scaleX;
         }
         if(scaleY != 1)
         {
            _loc1_ += "\" abs_scale_y=\"" + scaleY;
         }
         if(alpha < 1)
         {
            _loc1_ += "\" abs_a=\"" + alpha;
         }
         return _loc1_ + "\"";
      }
   }
}

