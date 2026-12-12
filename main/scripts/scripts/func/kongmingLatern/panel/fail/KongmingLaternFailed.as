package func.kongmingLatern.panel.fail
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.kongmingLatern.KongmingLaternControl;
   import func.kongmingLatern.data.KongmingAllData;
   import func.kongmingLatern.protocal.KongmingSend;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.window.WindowPage;
   
   public class KongmingLaternFailed extends WindowPage
   {
      
      private var m_btnContinue:F_button;
      
      private var m_txtFireCount:F_label;
      
      public function KongmingLaternFailed(param1:MovieClip, param2:int)
      {
         super(param1,param2);
      }
      
      override protected function initName() : void
      {
         m_btnContinue = new F_button(m_content["fla_btnContinue"] as SimpleButton);
         m_txtFireCount = new F_label(m_content["fla_txtFireCount"] as TextField);
      }
      
      private function onContinue(param1:MouseEvent) : void
      {
         KongmingSend.clearRecord();
      }
      
      override public function addInit() : void
      {
         m_btnContinue.addEventListener("click",onContinue);
      }
      
      override public function removeInit() : void
      {
         m_btnContinue.removeEventListener("click",onContinue);
      }
      
      override public function refresh(param1:int) : void
      {
         var _loc2_:KongmingAllData = KongmingLaternControl.getInstance().allData;
         m_txtFireCount.text = "剩余许愿牌：" + _loc2_.fireCount;
      }
   }
}

