package render.role
{
   import control.IRenderControl;
   import control.load.IBitmapDataHolder;
   import control.obstacleMonster.ObstacleMonsterData;
   import data.IActionDataHolder;
   
   public class ObstacleMonster extends Monster4Story
   {
      
      public var obsMonData:ObstacleMonsterData;
      
      public function ObstacleMonster(param1:IBitmapDataHolder, param2:IActionDataHolder, param3:IRenderControl)
      {
         super(param1,param2,param3);
      }
      
      override public function destroy() : void
      {
         super.destroy();
         obsMonData = null;
      }
   }
}

