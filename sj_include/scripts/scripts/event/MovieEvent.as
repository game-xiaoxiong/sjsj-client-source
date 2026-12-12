package event
{
   public class MovieEvent extends ParameterEvent
   {
      
      public static const MOVIE_FINAL:String = "movieFinal";
      
      public static const MOVIE_AUTO_CHANGE:String = "movieAutoChange";
      
      public function MovieEvent(param1:String, param2:* = null, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param2,param3,param4);
      }
   }
}

