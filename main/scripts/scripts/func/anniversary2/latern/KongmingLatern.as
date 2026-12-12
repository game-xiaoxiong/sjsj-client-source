package func.anniversary2.latern
{
   import flash.display.MovieClip;
   import func.kongmingLatern.KongmingLaternControl;
   import func.kongmingLatern.protocal.KongmingSend;
   import uiComponent.window.WindowPage;
   
   public class KongmingLatern extends WindowPage
   {
      
      public function KongmingLatern(param1:MovieClip, param2:int)
      {
         super(param1,param2);
      }
      
      override protected function initName() : void
      {
         KongmingLaternControl.getInstance().initPanel(m_content);
      }
      
      override public function addInit() : void
      {
         KongmingLaternControl.getInstance().addInit();
      }
      
      override public function removeInit() : void
      {
         KongmingLaternControl.getInstance().removeInit();
      }
      
      override public function switchToPage() : void
      {
         if(!KongmingLaternControl.getInstance().allData.hasGetFire)
         {
            KongmingSend.getFire();
         }
      }
   }
}

