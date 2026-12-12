package wx.component
{
   public class StatelessType
   {
      
      public static const UP:StatelessType = new StatelessType();
      
      public static const OVER:StatelessType = new StatelessType();
      
      public static const DOWN:StatelessType = new StatelessType();
      
      public static const DISABLED:StatelessType = new StatelessType();
      
      public static const SELECTED_UP:StatelessType = new StatelessType();
      
      public static const SELECTED_OVER:StatelessType = new StatelessType();
      
      public static const SELECTED_DOWN:StatelessType = new StatelessType();
      
      public static const SELECTED_DISABLED:StatelessType = new StatelessType();
      
      public function StatelessType()
      {
         super();
      }
      
      public function toString() : String
      {
         var _loc1_:String = "";
         switch(this)
         {
            case UP:
               _loc1_ = "up";
               break;
            case OVER:
               _loc1_ = "over";
               break;
            case DOWN:
               _loc1_ = "down";
               break;
            case DISABLED:
               _loc1_ = "disabled";
               break;
            case SELECTED_UP:
               _loc1_ = "selected_up";
               break;
            case SELECTED_OVER:
               _loc1_ = "selected_over";
               break;
            case SELECTED_DOWN:
               _loc1_ = "selected_down";
               break;
            case SELECTED_DISABLED:
               _loc1_ = "selected_disabled";
         }
         return _loc1_;
      }
   }
}

