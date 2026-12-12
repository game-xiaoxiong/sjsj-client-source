package render.role
{
   import control.IRenderControl;
   import control.load.IBitmapDataHolder;
   import data.IActionDataHolder;
   
   public class EscapeMonster extends Monster4Story
   {
      
      private var m_excapeX:Number = 0;
      
      public function EscapeMonster(param1:IBitmapDataHolder, param2:IActionDataHolder, param3:IRenderControl)
      {
         super(param1,param2,param3);
      }
      
      public function get excapeX() : Number
      {
         return m_excapeX;
      }
      
      public function set excapeX(param1:Number) : void
      {
         m_excapeX = param1;
      }
   }
}

