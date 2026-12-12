package ui.room.jianzhong
{
   public class JianzhongControl
   {
      
      public static const PASS_ID:int = 730002;
      
      private static var g_instance:JianzhongControl;
      
      public function JianzhongControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : JianzhongControl
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new JianzhongControl();
         return g_instance;
      }
   }
}

