package addiction
{
   import common.php_interface.PayJs;
   
   public class AddictionCheck
   {
      
      public function AddictionCheck()
      {
         super();
      }
      
      public static function showPayViewCheck() : void
      {
         PayJs.ShowPayView();
      }
   }
}

