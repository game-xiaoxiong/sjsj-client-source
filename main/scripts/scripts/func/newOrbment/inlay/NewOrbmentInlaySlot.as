package func.newOrbment.inlay
{
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.newOrbment.NewOrbmentControl;
   import func.orbment.OneOrbmentSlot;
   import func.orbment.OrbmentSoulLineConfig;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   
   public class NewOrbmentInlaySlot
   {
      
      private var m_content:MovieClip;
      
      private var m_lineId:int;
      
      private var m_slotId:int;
      
      private var m_currentSlotId:int;
      
      private var m_mcSlot:MovieClip;
      
      private var m_mcOptions:MovieClip;
      
      private var m_btnInlay:F_button;
      
      private var m_btnUpgrade:F_button;
      
      private var m_mcNotOpen:MovieClip;
      
      private var m_mcSlotStone:F_absGrid;
      
      private var m_mcShining:MovieClip;
      
      private var m_mcColorLimit:MovieClip;
      
      private var m_textSlotLevel:F_label;
      
      private var m_textStoneName:F_label;
      
      private var m_mcInlayNotEnabled:F_itemTip;
      
      private var m_mcLevelUpNotEnabled:F_itemTip;
      
      private var m_btnLevelUpFrom0:F_button;
      
      private var m_btnGetOut:F_button;
      
      private var m_currentLevel:int;
      
      public function NewOrbmentInlaySlot(param1:MovieClip, param2:int, param3:int)
      {
         super();
         this.m_lineId = param2;
         this.m_slotId = param3;
         m_content = param1;
         initName();
      }
      
      public function initName() : void
      {
         m_mcOptions = m_content["fla_mcOptions"] as MovieClip;
         m_btnInlay = new F_button(m_content["fla_mcOptions"]["fla_btnInlay"] as SimpleButton);
         m_btnUpgrade = new F_button(m_content["fla_mcOptions"]["fla_btnUpgrade"] as SimpleButton);
         m_btnGetOut = new F_button(m_content["fla_mcOptions"]["fla_btnGetOut"] as SimpleButton);
         m_mcSlot = m_content["fla_mcSlot"] as MovieClip;
         m_mcNotOpen = m_mcSlot["fla_mcNotOpen"] as MovieClip;
         m_mcSlotStone = new F_absGrid(0,m_mcSlot["fla_mcSlotStone"] as MovieClip);
         m_mcShining = m_mcSlot["fla_mcShining"] as MovieClip;
         m_mcShining.stop();
         m_mcColorLimit = m_mcSlot["fla_mcColorLimit"] as MovieClip;
         m_mcColorLimit.stop();
         m_textSlotLevel = new F_label(m_content["fla_textSlotLevel"] as TextField);
         m_textStoneName = new F_label(m_content["fla_textStoneName"] as TextField);
         this.m_mcOptions.visible = false;
         m_mcInlayNotEnabled = new F_itemTip(m_mcOptions["fla_mcInlayNotEnabled"] as MovieClip);
         m_mcInlayNotEnabled.tipContent = "请先开封星魂插槽";
         m_mcLevelUpNotEnabled = new F_itemTip(m_mcOptions["fla_mcLevelUpNotEnabled"] as MovieClip);
         m_mcLevelUpNotEnabled.tipContent = "星魂插槽已升至最高级";
         m_btnLevelUpFrom0 = new F_button(m_mcOptions["fla_btnLevelUpFrom0"] as SimpleButton);
         m_content.addEventListener("mouseOver",onMouseOver);
         m_content.addEventListener("mouseOut",onMouseOut);
         m_mcSlot.buttonMode = true;
         m_btnInlay.addEventListener("click",onInlay);
         m_btnUpgrade.addEventListener("click",onUpgrade);
         m_btnLevelUpFrom0.addEventListener("click",onUpgrade);
         m_btnGetOut.addEventListener("click",onGetOut);
         m_mcSlot.addEventListener("click",onClickSlot);
         m_btnGetOut.addEventListener("mouseOver",onToGetOut);
         m_btnGetOut.addEventListener("mouseOut",onToGetOutMouseOut);
      }
      
      private function onToGetOut(param1:MouseEvent) : void
      {
         NewOrbmentControl.getInstance().setTobeChange(this.m_currentSlotId,-1);
      }
      
      private function onToGetOutMouseOut(param1:MouseEvent) : void
      {
         NewOrbmentControl.getInstance().setTobeChange(NewOrbmentControl.getInstance().panelData.selectedOrbmentSlot,0);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         this.m_mcOptions.visible = true;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         this.m_mcOptions.visible = false;
      }
      
      private function onInlay(param1:MouseEvent) : void
      {
         NewOrbmentControl.getInstance().selectOrbmentSlot(this.m_currentSlotId);
         NewOrbmentControl.getInstance().openStonePanel();
      }
      
      private function onUpgrade(param1:MouseEvent) : void
      {
         NewOrbmentControl.getInstance().selectOrbmentSlot(this.m_currentSlotId);
         NewOrbmentControl.getInstance().openUpgradePanel();
      }
      
      private function onGetOut(param1:MouseEvent) : void
      {
         NewOrbmentControl.getInstance().selectOrbmentSlot(this.m_currentSlotId);
         NewOrbmentControl.getInstance().inlayItem(0);
      }
      
      private function onClickSlot(param1:MouseEvent) : void
      {
         if(m_currentLevel == 0)
         {
            NewOrbmentControl.getInstance().selectOrbmentSlot(this.m_currentSlotId);
            NewOrbmentControl.getInstance().openUpgradePanel();
         }
         else
         {
            NewOrbmentControl.getInstance().selectOrbmentSlot(this.m_currentSlotId);
            NewOrbmentControl.getInstance().openStonePanel();
         }
      }
      
      public function setOrbmentSlotId(param1:int) : void
      {
         var _loc2_:OneOrbmentSlot = null;
         m_currentSlotId = param1;
         if(param1 == 0)
         {
            this.m_content.visible = false;
         }
         else
         {
            this.m_content.visible = true;
            _loc2_ = OrbmentSoulLineConfig.getInstance().getSlotData(m_currentSlotId / 10,m_currentSlotId % 10);
            if(_loc2_)
            {
               if(_loc2_.limit > 0)
               {
                  this.m_mcColorLimit.gotoAndStop(_loc2_.limit);
               }
               else
               {
                  this.m_mcColorLimit.gotoAndStop(8);
               }
            }
         }
      }
      
      public function refresh(param1:SoulSlotData) : void
      {
         var _loc4_:Object = null;
         var _loc2_:PropBaseData = null;
         if(m_currentSlotId == 0)
         {
            return;
         }
         if(!param1)
         {
            return;
         }
         var _loc3_:Array = param1.ball.orbmentSlotList;
         if(_loc3_)
         {
            _loc4_ = _loc3_[this.m_currentSlotId % 10];
            if(_loc4_)
            {
               m_currentLevel = _loc4_.level;
               if(_loc4_.level > 0)
               {
                  this.m_textSlotLevel.visible = true;
                  this.m_textSlotLevel.text = "Lv" + _loc4_.level;
                  this.m_mcNotOpen.visible = false;
                  this.m_btnInlay.visible = true;
                  m_mcInlayNotEnabled.visible = false;
               }
               else
               {
                  this.m_textSlotLevel.visible = false;
                  this.m_mcNotOpen.visible = true;
                  this.m_btnInlay.visible = false;
                  m_mcInlayNotEnabled.visible = true;
               }
               if(_loc4_.level >= 5)
               {
                  this.m_btnUpgrade.visible = false;
                  this.m_mcLevelUpNotEnabled.visible = true;
                  this.m_btnLevelUpFrom0.visible = false;
               }
               else if(_loc4_.level == 0)
               {
                  this.m_btnUpgrade.visible = false;
                  this.m_mcLevelUpNotEnabled.visible = false;
                  this.m_btnLevelUpFrom0.visible = true;
               }
               else
               {
                  this.m_btnUpgrade.visible = true;
                  this.m_mcLevelUpNotEnabled.visible = false;
                  this.m_btnLevelUpFrom0.visible = false;
               }
               _loc2_ = GameData.g_propList.getProp(_loc4_.item);
               if(_loc2_)
               {
                  this.m_mcSlotStone.addOrUpdateIcon(_loc2_);
                  m_textStoneName.text = _loc2_.name;
                  m_textStoneName.visible = true;
                  m_btnGetOut.visible = true;
               }
               else
               {
                  m_textStoneName.visible = false;
                  this.m_mcSlotStone.addOrUpdateIcon(null);
                  m_btnGetOut.visible = false;
               }
            }
            else
            {
               this.m_textSlotLevel.visible = false;
               m_textStoneName.visible = false;
               this.m_mcSlotStone.addOrUpdateIcon(null);
               m_btnGetOut.visible = false;
            }
         }
         else
         {
            m_textStoneName.visible = false;
            this.m_mcSlotStone.addOrUpdateIcon(null);
            m_btnGetOut.visible = false;
         }
         if(this.m_currentSlotId == NewOrbmentControl.getInstance().panelData.selectedOrbmentSlot)
         {
            this.m_mcShining.visible = true;
            this.m_mcShining.play();
         }
         else
         {
            this.m_mcShining.visible = false;
            this.m_mcShining.stop();
         }
      }
   }
}

