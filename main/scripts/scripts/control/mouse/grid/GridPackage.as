package control.mouse.grid
{
   public class GridPackage extends AbsGrid
   {
      
      public function GridPackage(param1:int = 0)
      {
         super(param1);
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         super.onMouseOutHandler(null);
      }
   }
}

