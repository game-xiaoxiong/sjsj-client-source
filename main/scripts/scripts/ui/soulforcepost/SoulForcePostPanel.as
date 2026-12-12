package ui.soulforcepost
{
   import cfg.Global;
   import control.HintTextControl;
   import data.GameData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.adventure.AdventureMapContorl;
   import ui.mainUI.MainUIContorl;
   import ui.soul.SoulControl;
   import uiComponent.button.F_button;
   import uiComponent.window.F_window;
   
   public class SoulForcePostPanel extends F_window
   {
      
      private var m_firstBtn:F_button;
      
      private var m_secondBtn:F_button;
      
      private var m_thirdBtn:F_button;
      
      private var m_dynamicImage:MovieClip;
      
      public function SoulForcePostPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["SoulForcePost"];
      }
      
      override public function show() : void
      {
         super.show();
         if(m_dynamicImage != null)
         {
            m_dynamicImage.play();
         }
         Global.g_LocalEvents.addEventListener("activity_data_change",onActivityDataChange);
         if(!m_loadCompleted)
         {
            return;
         }
         invalidateDisplayList();
      }
      
      override public function hide() : void
      {
         super.hide();
         if(m_dynamicImage != null)
         {
            m_dynamicImage.stop();
         }
      }
      
      private function onActivityDataChange(param1:LocalEvent) : void
      {
         invalidateDisplayList();
      }
      
      public function update() : void
      {
         if(!m_loadCompleted)
         {
            return;
         }
         invalidateDisplayList();
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
      }
      
      override public function destroy() : void
      {
         super.destroy();
         Global.g_LocalEvents.removeEventListener("activity_data_change",onActivityDataChange);
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_SoulForce_Post") as MovieClip;
         m_firstBtn = new F_button(m_mainView["firstLinkBtn"]);
         m_secondBtn = new F_button(m_mainView["secondLinkBtn"]);
         m_thirdBtn = new F_button(m_mainView["thirdLinkBtn"]);
         m_dynamicImage = m_mainView["dynamicImageMC"];
         m_firstBtn.addEventListener("click",onFirstBtn);
         m_secondBtn.addEventListener("click",onSecondBtn);
         m_thirdBtn.addEventListener("click",onThirdBtn);
         super.createChildren();
         closeBtn = m_mainView["fla_btnClose"];
      }
      
      private function onFirstBtn(param1:MouseEvent) : void
      {
         this.hide();
         var _loc2_:SoulSlotData = SoulModel.getInstance().getSoul(GameData.me.slotID);
         if(_loc2_.ball.getExtendAbilityIndex() <= 0)
         {
            HintTextControl.getInstance().showMsgById(2401);
         }
         else
         {
            SoulModel.getInstance().curShowSoul = _loc2_;
            MainUIContorl.getInstance().selectIndex = 2;
            SoulControl.getInstance().switchTab(2);
         }
      }
      
      private function onSecondBtn(param1:MouseEvent) : void
      {
         this.hide();
         AdventureMapContorl.getInstance().openOrClosePanel();
      }
      
      private function onThirdBtn(param1:MouseEvent) : void
      {
         this.hide();
         var _loc2_:SoulSlotData = SoulModel.getInstance().getSoul(GameData.me.slotID);
         if(_loc2_.ball.getExtendAbilityIndex() <= 0)
         {
            HintTextControl.getInstance().showMsgById(2401);
         }
         else
         {
            SoulModel.getInstance().curShowSoul = _loc2_;
            MainUIContorl.getInstance().selectIndex = 2;
            SoulControl.getInstance().switchTab(2);
         }
      }
   }
}

