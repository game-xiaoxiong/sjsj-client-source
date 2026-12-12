package func.unifyWorld
{
   import cfg.Global;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_gridSoulWithLevel;
   import uiComponent.text.F_label;
   
   public class SoulListItems
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_soulSlot:F_gridSoulWithLevel;
      
      private var m_selectSoulBtn:F_button;
      
      private var m_healthyLabel:MovieClip;
      
      private var m_exchangeSoulBtn:F_button;
      
      private var m_healthyMc:MovieClip;
      
      private var m_healthyText:F_label;
      
      private var m_healthyPercent:MovieClip;
      
      private var m_healthyAddBtn:F_button;
      
      private var m_shadowMc:MovieClip;
      
      public function SoulListItems(param1:MovieClip, param2:int)
      {
         super();
         this.m_content = param1;
         this.m_index = param2;
         this.initName();
      }
      
      public function get exchangeSoulBtn() : F_button
      {
         return m_exchangeSoulBtn;
      }
      
      public function set exchangeSoulBtn(param1:F_button) : void
      {
         m_exchangeSoulBtn = param1;
      }
      
      public function get selectSoulBtn() : F_button
      {
         return m_selectSoulBtn;
      }
      
      public function set selectSoulBtn(param1:F_button) : void
      {
         m_selectSoulBtn = param1;
      }
      
      private function initName() : void
      {
         this.m_soulSlot = new F_gridSoulWithLevel(this.m_content["fla_soulSlotMc"] as MovieClip);
         this.m_selectSoulBtn = new F_button(this.m_content["fla_selectSoulBtn"]);
         this.m_healthyLabel = this.m_content["fla_healthyLabel"] as MovieClip;
         this.m_exchangeSoulBtn = new F_button(this.m_content["fla_exchangeSoulBtn"]);
         this.m_healthyMc = this.m_content["fla_healthyPMc"] as MovieClip;
         this.m_healthyPercent = this.m_healthyMc["fla_healthyPercentMc"] as MovieClip;
         this.m_healthyText = new F_label(this.m_healthyMc["fla_healthyPercentTf"] as TextField);
         this.m_healthyAddBtn = new F_button(this.m_content["fla_healthyBtn"]);
         this.m_shadowMc = this.m_content["fla_mcShadow"] as MovieClip;
         m_shadowMc.gotoAndStop(1);
         m_shadowMc.visible = false;
         m_shadowMc.addFrameScript(m_shadowMc.totalFrames - 40,onTidyTimerComplete);
         this.addEvents();
         this.update();
      }
      
      private function addEvents() : void
      {
         this.m_selectSoulBtn.addEventListener("click",onSelectSoul);
         this.m_exchangeSoulBtn.addEventListener("click",onExchangeSoul);
         this.m_healthyAddBtn.addEventListener("click",onHealthyAdd);
         Global.g_LocalEvents.addEventListener("SOUL_LIST_CHANGED",onSoulListChangeUpdate);
      }
      
      private function onTidyTimerComplete() : void
      {
         m_shadowMc.gotoAndStop(1);
         m_shadowMc.visible = false;
         this.m_selectSoulBtn.button.mouseEnabled = true;
         this.m_exchangeSoulBtn.button.mouseEnabled = true;
      }
      
      public function shadowTipMove() : void
      {
         if(m_shadowMc.visible == true)
         {
            return;
         }
         m_shadowMc.gotoAndPlay(1);
         m_shadowMc.visible = true;
         this.m_selectSoulBtn.button.mouseEnabled = false;
         this.m_exchangeSoulBtn.button.mouseEnabled = false;
      }
      
      private function onSelectSoul(param1:MouseEvent) : void
      {
         DistributeArmyModule.getInstance().distributeArmyData.currentSoulSlotId = this.m_index + 1;
         DistributeArmyModule.getInstance().distributeArmyData.flag = false;
         DistributeArmyModule.getInstance().distributeArmyData.protcolLockNum = 3;
         ChooseSoulModel.getInstance().getSoulFromAllGoods();
      }
      
      private function onExchangeSoul(param1:MouseEvent) : void
      {
         DistributeArmyModule.getInstance().distributeArmyData.currentSoulSlotId = this.m_index + 1;
         DistributeArmyModule.getInstance().distributeArmyData.flag = true;
         DistributeArmyModule.getInstance().distributeArmyData.protcolLockNum = 3;
         ChooseSoulModel.getInstance().getSoulFromAllGoods();
      }
      
      private function onHealthyAdd(param1:MouseEvent) : void
      {
      }
      
      public function update() : void
      {
         this.updateSoulSlots();
      }
      
      private function onSoulListChangeUpdate(param1:LocalEvent) : void
      {
         this.updateSoulSlots();
         DistributeArmyModule.getInstance().update();
         if(DistributeArmyModule.getInstance().distributeArmyData.protcolLockNum == 2)
         {
            DistributeArmyModule.getInstance().distributeArmyData.protcolLockNum = 3;
         }
         if(DistributeArmyModule.getInstance().distributeArmyData.protcolLockNum == 4)
         {
            DistributeArmyModule.getInstance().distributeArmyData.protcolLockNum = 3;
         }
         var _loc2_:Boolean = DistributeArmyModule.getInstance().distributeArmyData.flag;
         if(_loc2_)
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("SOUL_WAS_CHANGED_BY_SEAL"));
         }
      }
      
      public function updateSoulSlots() : void
      {
         var _loc1_:SoulSlotData = null;
         _loc1_ = SoulModel.getInstance().getSoul(this.m_index + 1);
         this.m_soulSlot.update(_loc1_);
         if(_loc1_ && _loc1_.ball)
         {
            this.soulSlotNotEmpty();
         }
         else
         {
            this.soulSlotEmpty();
         }
      }
      
      public function updateOtherCompnents() : void
      {
      }
      
      public function soulSlotEmpty() : void
      {
         this.m_exchangeSoulBtn.visible = false;
         this.m_healthyLabel.visible = false;
         this.m_healthyMc.visible = false;
         this.m_healthyPercent.stop();
         this.m_healthyAddBtn.visible = false;
         this.m_selectSoulBtn.visible = true;
      }
      
      public function soulSlotNotEmpty() : void
      {
         this.m_exchangeSoulBtn.visible = true;
         this.m_healthyLabel.visible = false;
         this.m_healthyMc.visible = false;
         this.m_healthyAddBtn.visible = false;
         this.m_selectSoulBtn.visible = false;
      }
   }
}

