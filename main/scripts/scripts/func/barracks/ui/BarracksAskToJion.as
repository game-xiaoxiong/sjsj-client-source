package func.barracks.ui
{
   import cfg.Global;
   import control.HintTextControl;
   import control.catchCat.CatchCatModule;
   import data.soul.SoulModel;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.barracks.data.BarracksDataControl;
   import func.barracks.protocal.GodCampSend;
   import uiComponent.window.F_window;
   
   public class BarracksAskToJion extends F_window
   {
      
      private var m_jion:SimpleButton;
      
      private var m_check:SimpleButton;
      
      private var m_exp:MovieClip;
      
      private var m_inited:Boolean;
      
      public function BarracksAskToJion()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         m_barType = 1;
         moveable = false;
         m_resourceList = ["Barracks_Jion"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         invalidateDisplayList();
         updatePanel();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_Barracks_Jion_Member") as MovieClip;
         m_exp = m_mainView["fla_mcExpBar"] as MovieClip;
         m_jion = m_mainView["fla_btnJion"] as SimpleButton;
         m_jion.addEventListener("click",onJoin);
         m_check = m_mainView["fla_btnCheck"] as SimpleButton;
         m_check.addEventListener("click",onCheck);
         CatchCatModule.getInstance().pushMovieClip(48,m_mainView["fla_mcCatchCatMonsterLava"]);
         super.createChildren();
         m_inited = true;
         updatePanel();
      }
      
      public function updatePanel() : void
      {
         if(!m_inited)
         {
            return;
         }
         var _loc1_:int = int(SoulModel.getInstance().getMaxLevel());
         if(_loc1_ > 50)
         {
            _loc1_ = 100;
         }
         else
         {
            _loc1_ += _loc1_;
         }
         m_exp.gotoAndStop(_loc1_);
         if(BarracksDataControl.getInstance().isInList)
         {
            m_check.visible = true;
         }
         else
         {
            m_check.visible = false;
         }
      }
      
      private function onCheck(param1:MouseEvent) : void
      {
         HintTextControl.getInstance().showMsgById(3201);
      }
      
      private function onJoin(param1:MouseEvent) : void
      {
         if(BarracksDataControl.getInstance().isInList)
         {
            HintTextControl.getInstance().showMsgById(3201);
         }
         else
         {
            windowClose();
            GodCampSend.requestJoinBarracks();
         }
      }
   }
}

