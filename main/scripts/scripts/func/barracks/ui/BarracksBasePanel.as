package func.barracks.ui
{
   import cfg.Global;
   import control.catchCat.CatchCatModule;
   import control.ui.ChatMessageControl;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.barracks.data.BarracksDataControl;
   import uiComponent.text.F_playerName;
   import uiComponent.window.F_window;
   
   public class BarracksBasePanel extends F_window
   {
      
      protected var m_memInfo:BarracksMemberInfo;
      
      protected var m_cmdInfo:BarracksCommanderInfo;
      
      protected var m_topInfo:BarracksTopMember;
      
      protected var m_name:F_playerName;
      
      protected var m_btnGuide:SimpleButton;
      
      protected var m_btnTalk:SimpleButton;
      
      protected var m_inited:Boolean;
      
      protected var m_control:BarracksDataControl;
      
      public function BarracksBasePanel()
      {
         super();
         m_control = BarracksDataControl.getInstance();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         m_barType = 2;
         moveable = false;
         m_resourceList = ["Barracks_MainView"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         invalidateDisplayList();
      }
      
      override protected function createChildren() : void
      {
         if(m_mainView == null)
         {
            m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_Barracks_MainView_Commander") as MovieClip;
         }
         CatchCatModule.getInstance().pushMovieClip(48,m_mainView["fla_mcCatchCatMonsterLava"] as MovieClip);
         CatchCatModule.getInstance().pushMovieClip(54,m_mainView["fla_mcCatchCatZhaoYunWeapon"] as MovieClip);
         m_memInfo = new BarracksMemberInfo(m_mainView["fla_mcMemberInfo"] as MovieClip);
         m_cmdInfo = new BarracksCommanderInfo(m_mainView["fla_mcCommanderInfo"] as MovieClip);
         m_topInfo = new BarracksTopMember(m_mainView["fla_mcTopMember"] as MovieClip);
         m_name = new F_playerName(m_mainView["fla_textCampName"] as TextField);
         m_btnGuide = m_mainView["fla_btnGuide"] as SimpleButton;
         m_btnGuide.addEventListener("click",onGuide);
         m_btnTalk = m_mainView["fla_btnTalk"] as SimpleButton;
         m_btnTalk.addEventListener("click",onTalk);
         m_name.showFrame = true;
         m_name.update(GameData.me);
         super.createChildren();
      }
      
      protected function onGuide(param1:MouseEvent) : void
      {
         trace("guide");
      }
      
      protected function onTalk(param1:MouseEvent) : void
      {
         trace("talk");
         ChatMessageControl.getInstance().openBarracksChat();
      }
      
      public function updatePanel() : void
      {
         var _loc1_:BarracksDataControl = BarracksDataControl.getInstance();
         m_name.update(_loc1_.cmdData.playerData);
         m_topInfo.setdata(_loc1_.topData);
         m_cmdInfo.setdata(_loc1_.cmdData,_loc1_.campInfo);
         m_memInfo.updatePanel();
      }
   }
}

