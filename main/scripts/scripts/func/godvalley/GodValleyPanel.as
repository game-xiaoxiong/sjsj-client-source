package func.godvalley
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import newFunc.qiHunPass.QiHunPassControl;
   import ui.godSelected.GodSelectedControl;
   import ui.godcatch.GodCatchControl;
   import uiComponent.button.F_button;
   import uiComponent.window.F_window;
   
   public class GodValleyPanel extends F_window
   {
      
      private var m_vecBtns:Vector.<F_button>;
      
      public function GodValleyPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = false;
         m_layer = 5;
         m_resourceList = ["GodValleyUI"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_GodValley_MainUI") as MovieClip;
         initPanel();
         super.createChildren();
         updateData();
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         updateData();
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
      }
      
      private function initPanel() : void
      {
         var _loc1_:int = 0;
         m_vecBtns = new Vector.<F_button>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_vecBtns.push(new F_button(m_mainView["fla_btnItem" + _loc1_]));
            m_vecBtns[_loc1_].name = "fla_btnItem" + _loc1_;
            m_vecBtns[_loc1_].addEventListener("click",onClick);
            _loc1_++;
         }
      }
      
      public function updateData() : void
      {
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         switch(param1.currentTarget.name)
         {
            case "fla_btnItem0":
               GodSelectedControl.getInstance().openPanelSearch();
               break;
            case "fla_btnItem1":
               GodSelectedControl.getInstance().openPanelSynth();
               break;
            case "fla_btnItem2":
               GodCatchControl.instance.onOpenCatchPanel();
               break;
            case "fla_btnItem3":
               QiHunPassControl.getInstance().openPanel();
         }
      }
   }
}

