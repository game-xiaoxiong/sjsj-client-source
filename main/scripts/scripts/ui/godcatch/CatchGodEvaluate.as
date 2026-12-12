package ui.godcatch
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import uiComponent.button.F_button;
   import uiComponent.window.F_window;
   
   public class CatchGodEvaluate extends F_window implements ITween
   {
      
      private var m_godListView:GodListView;
      
      private var m_btnSure:F_button;
      
      public function CatchGodEvaluate(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         layer = 10;
         hasMask = true;
         moveable = false;
         m_resourceList = ["WeaponGhostEvaluate"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_WeaponGhost_Evaluate") as MovieClip;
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
         GodCatchControl.instance.onExiteCatchMap();
         TweenControl.getInstance().removeTween(this);
      }
      
      private function initPanel() : void
      {
         m_godListView = new GodListView(m_mainView["fla_mcpatchItems"]);
         m_btnSure = new F_button(m_mainView["fla_btnSure"]);
         m_btnSure.addEventListener("click",onClick);
      }
      
      public function updateData() : void
      {
         var _loc1_:CatchGodData = null;
         if(m_godListView)
         {
            _loc1_ = GodCatchControl.instance.getCatchGodDataBySoulId(GodCatchControl.instance.iSeletedSoulId);
            if(_loc1_)
            {
               m_godListView.updatePatchNum(_loc1_.GodList);
            }
            m_godListView.onUpdateIcon();
         }
         TweenControl.getInstance().addTween(this);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         this.hide();
         GodCatchControl.instance.isShowAppraisalPanel();
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         if(m_godListView)
         {
            m_godListView.refresh(param1);
         }
      }
   }
}

