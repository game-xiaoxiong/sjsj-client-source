package func.childrensday.makeZongzi
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.PKRace.PKRaceControl;
   import func.childrensday.ChildrensDayData;
   import func.childrensday.ChildrensDayModule;
   import func.sportGameThird.SportGameThirdControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class OnePlaceToGo
   {
      
      private var m_index:int;
      
      private var m_content:MovieClip;
      
      private var m_btnGO:F_button;
      
      private var m_textDescribe:F_label;
      
      public function OnePlaceToGo(param1:int, param2:MovieClip)
      {
         super();
         m_index = param1;
         m_content = param2;
         initName();
      }
      
      private function initName() : void
      {
         m_textDescribe = new F_label(m_content["fla_textDescribe"] as TextField);
         m_textDescribe.text = String(ChildrensDayData.describeArr[this.m_index]);
         m_btnGO = new F_button(m_content["fla_btnGO"] as SimpleButton);
         m_btnGO.addEventListener("click",onGoClick);
      }
      
      private function onGoClick(param1:MouseEvent) : void
      {
         switch(this.m_index)
         {
            case 0:
            case 1:
            case 2:
               SportGameThirdControl.getInstance().openPanel(5);
               ChildrensDayModule.getInstance().closePanel();
               break;
            case 3:
               PKRaceControl.getInstance().openPKRacePanel();
               ChildrensDayModule.getInstance().closePanel();
         }
      }
   }
}

