package control.pass
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.MailControl;
   import control.map.MapControl;
   import control.map.MapSwitchControl;
   import data.GameData;
   import data.map.MapData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import newFunc.musicSetting.MusicSettingControl;
   import ui.customerService.CustomerServiceControl;
   import ui.mainUI.MainUIContorl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class CommonAreaView extends Sprite
   {
      
      public var m_btnExit:F_button;
      
      private var m_mainView:MovieClip;
      
      private var m_GMServiecBtn:F_button;
      
      private var m_GMServiecSignMC:MovieClip;
      
      private var m_btnMail:F_button;
      
      private var m_mailSign:MovieClip;
      
      private var m_btnMusicSet:F_button;
      
      private var m_tfSceneName:F_label;
      
      private var m_mcScene:MovieClip;
      
      public function CommonAreaView()
      {
         super();
         initNormal();
      }
      
      private function initNormal() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_CommonArea_FollowView") as MovieClip;
         this.addChild(m_mainView);
         m_mcScene = m_mainView["fla_mcSceneInfo"];
         m_btnExit = new F_button(m_mainView["fla_btnExit"]);
         m_btnExit.addEventListener("click",onLeaveBtnClick);
         m_btnMusicSet = new F_button(m_mcScene["fla_btnMusicSet"]);
         m_btnMusicSet.addEventListener("click",onMusicSetClick);
         m_tfSceneName = new F_label(m_mcScene["fla_txtSceneName"]);
         m_btnMail = new F_button(m_mcScene["fla_btnMail"]);
         m_mailSign = m_mcScene["fla_mcMailSign"];
         m_mailSign.mouseEnabled = false;
         m_btnMail.addEventListener("click",onMailBtnClick);
         Global.g_LocalEvents.addEventListener("HAS_NEW_MAIL",onHasNewMail);
         onHasNewMail(null);
         m_GMServiecSignMC = m_mcScene["fla_mcGMSign"];
         m_GMServiecSignMC.visible = false;
         m_GMServiecSignMC.stop();
         m_GMServiecBtn = new F_button(m_mcScene["fla_btnGMService"]);
         m_GMServiecBtn.addEventListener("click",onGMSerivec);
         if(MainUIContorl.getInstance().hasGMSign)
         {
            hasGMInfo();
         }
         m_mcScene.visible = !GameData.g_isClassicMode;
      }
      
      public function hasGMInfo() : void
      {
         m_GMServiecSignMC.play();
         m_GMServiecSignMC.visible = true;
      }
      
      private function onGMSerivec(param1:MouseEvent) : void
      {
         m_GMServiecSignMC.visible = false;
         m_GMServiecSignMC.stop();
         CustomerServiceControl.getInstance().openPanel();
      }
      
      private function onMusicSetClick(param1:MouseEvent) : void
      {
         MusicSettingControl.getInstance().openPanel();
      }
      
      private function onHasNewMail(param1:LocalEvent) : void
      {
         var _loc2_:int = MailControl.getInstance().getNewMailStatus();
         if(_loc2_ == 1)
         {
            m_mailSign.visible = false;
         }
         else
         {
            m_mailSign.visible = true;
         }
      }
      
      private function onMailBtnClick(param1:MouseEvent) : void
      {
         MailControl.getInstance().openMailBox_request();
      }
      
      private function onLeaveBtnClick(param1:MouseEvent) : void
      {
         MapSwitchControl.getInstance().exitCommonArea();
      }
      
      public function updateSceneInfo() : void
      {
         var _loc1_:MapData = MapControl.getInstance().mapData;
         if(_loc1_)
         {
            m_tfSceneName.text = _loc1_.name;
         }
         m_btnExit.visible = staticCFG.isCommonArea();
      }
   }
}

