package ui.newSoulSkill
{
   import cfg.Global;
   import control.data.DataBackpackControl;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.awakeWeaponSystem.WeaponMaterialDataControl;
   import func.handBook.chooseSoul.ChooseSoulPanel;
   import net.protocol.soul.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class ComboSkillPanel extends UIComponent
   {
      
      private const ITEM_NUM:int = 12;
      
      private var m_content:MovieClip;
      
      private var m_btnClose:F_button;
      
      private var m_btnSelect:F_button;
      
      private var m_txtSoulDesc:F_label;
      
      private var m_txtTips:F_label;
      
      private var m_soulId:int;
      
      private var m_prop:PropBaseData;
      
      private var m_mcAlert:MovieClip;
      
      private var m_btnSure:F_button;
      
      private var m_grid:F_absGrid;
      
      private var m_mcType:MovieClip;
      
      private var m_btnBuy:F_button;
      
      public function ComboSkillPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         this.hasMask = true;
      }
      
      override protected function createChildren() : void
      {
         m_content = Global.g_ResourcesManager.getResForDisObj("Fla_ActiveCombo_Skill") as MovieClip;
         this.addElementAt(m_content,0);
         this.m_content.x = 230;
         m_txtTips = new F_label(m_content["fla_txtTips"] as TextField);
         m_btnClose = new F_button(m_content["fla_btnClose"] as SimpleButton);
         m_btnClose.addEventListener("click",onClose);
         m_btnSelect = new F_button(m_content["fla_btnSelectSoul"] as SimpleButton);
         m_btnSelect.addEventListener("click",onSelect);
         m_btnSure = new F_button(m_content["fla_btnActive"] as SimpleButton);
         m_btnSure.addEventListener("click",onActiveSure);
         m_grid = new F_absGrid(1,m_content["fla_mcSoulItem"]);
         m_mcType = m_content["fla_mcType"];
         m_mcType.gotoAndStop(1);
         m_btnBuy = new F_button(m_content["fla_btnBuy"] as SimpleButton);
         m_btnBuy.visible = false;
         m_btnBuy.addEventListener("click",onBuy);
         Global.g_LocalEvents.addEventListener("GOLD_CHANGED",updateGold);
      }
      
      private function updateGold(param1:LocalEvent) : void
      {
         this.updateSoul(this.m_soulId);
      }
      
      private function onActiveSure(param1:MouseEvent) : void
      {
         if(!this.m_prop)
         {
            PromptControl.getInstance().autoDestroyText("请先选择需要消耗的材料");
            return;
         }
         var _loc2_:String = "<font color=\'#CC00FF\'>极" + m_prop.name + "</font>";
         var _loc5_:String = "<font color=\'#CC00FF\'>" + SoulModel.getInstance().curShowSoul.ball.name + "</font>";
         var _loc4_:String = "确定消耗" + _loc2_ + "来激活" + _loc5_ + "的终结技吗？";
         if(this.m_prop.ItemKind2 == 155)
         {
            _loc4_ = "确定消耗<font color=\'#CC00FF\'>" + this.m_prop.name + "*200</font>来激活" + _loc5_ + "的终结技吗？";
         }
         else if(this.m_prop.ItemKind2 == 242)
         {
            _loc4_ = "确定消耗<font color=\'#CC00FF\'>" + this.m_prop.name + "*200</font>来激活" + _loc5_ + "的无双技能吗？";
         }
         var _loc3_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc4_,"系统提示",4);
         _loc3_.yesLabel = "确定";
         _loc3_.noLabel = "取消";
         _loc3_.yesCallBack = doActive;
         PromptWindowControl.getInstance().prompt(_loc3_);
      }
      
      private function doActive() : void
      {
         Send.sendActiveComboHSkill(this.m_prop.index);
      }
      
      private function onActiveCancel(param1:MouseEvent) : void
      {
         this.m_mcAlert.visible = false;
      }
      
      private function onClose(param1:MouseEvent) : void
      {
         this.m_prop = null;
         this.hide();
      }
      
      private function onCloseAlert(param1:MouseEvent) : void
      {
         this.m_mcAlert.visible = false;
      }
      
      private function checkSoulIsWar(param1:PropBaseData) : Boolean
      {
         var _loc2_:int = 0;
         var _loc3_:SoulSlotData = null;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _loc3_ = SoulModel.getInstance().getSoul(_loc2_ + 1);
            if(_loc3_ && _loc3_.ball)
            {
               if(_loc3_.ball.specId == param1.specId)
               {
                  return true;
               }
            }
            _loc2_++;
         }
         return false;
      }
      
      private function onBuy(param1:MouseEvent) : void
      {
         var _loc2_:MallData = null;
         _loc2_ = MallDataControl.getInstance().getMallDataById(this.m_prop.itemId);
         ShopControl.getInstance().openBuyWindow(_loc2_.prop,2,0,_loc2_,true);
      }
      
      private function onSelect(param1:MouseEvent) : void
      {
         var _loc4_:PropBaseData = null;
         var _loc5_:int = 0;
         var _loc3_:Array = GameData.g_goodsList.getAllItemsByItemId(m_soulId);
         var _loc2_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc4_ = _loc3_[_loc5_];
            if(_loc4_)
            {
               if(_loc4_.quality == 4 && !checkSoulIsWar(_loc4_))
               {
                  _loc2_.push(_loc4_);
               }
            }
            _loc5_++;
         }
         if(this.m_prop)
         {
            ChooseSoulPanel.getInstance().resetData(_loc2_,m_prop.specId);
         }
         else
         {
            ChooseSoulPanel.getInstance().resetData(_loc2_,"");
         }
         ChooseSoulPanel.getInstance().openChooseSoulPanel(selectSoul);
      }
      
      private function selectSoul(param1:PropBaseData) : void
      {
         m_prop = param1;
         if(param1)
         {
            m_grid.addOrUpdateIcon(m_prop);
         }
         ChooseSoulPanel.getInstance().hide();
      }
      
      override public function show() : void
      {
         super.show();
         this.updatePanel();
      }
      
      private function updateSoul(param1:int) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         m_soulId = param1;
         this.m_grid.addOrUpdateIcon(null);
         this.m_btnSelect.enabled = true;
         this.m_mcType.gotoAndStop(1);
         this.m_btnBuy.visible = false;
         var _loc3_:PropBaseData = GameData.g_propList.getProp(param1);
         if(_loc3_)
         {
            if(_loc3_.ItemKind2 == 155)
            {
               m_btnSelect.enabled = false;
               this.m_txtTips.htmlText = "1、需要<font color=\'#CC00FF\'>【" + _loc3_.name + "】*200</font>用来激活终结技能；" + "\n2、使用后该<font color=\'#CC00FF\'>【" + _loc3_.name + "】*200</font>" + "将被消耗；";
               _loc2_ = DataBackpackControl.getInstance().getCountBySubType(_loc3_.itemId);
               _loc3_.curHeapNum = _loc2_;
               this.m_prop = _loc3_;
               this.m_grid.addOrUpdateIcon(_loc3_);
            }
            else if(_loc3_.ItemKind2 == 242)
            {
               m_btnSelect.enabled = false;
               this.m_txtTips.htmlText = "1、需要<font color=\'#CC00FF\'>【" + _loc3_.name + "】*200</font>用来激活无双技能；" + "\n2、使用后该<font color=\'#CC00FF\'>【" + _loc3_.name + "】*200</font>" + "将被消耗；";
               _loc2_ = WeaponMaterialDataControl.getInstance().getItemCount(_loc3_.itemId);
               _loc3_.curHeapNum = _loc2_;
               this.m_prop = _loc3_;
               this.m_grid.addOrUpdateIcon(_loc3_);
               m_mcType.gotoAndStop(2);
               m_btnBuy.visible = true;
            }
            else
            {
               this.m_txtTips.htmlText = "1、选择<font color=\'#CC00FF\'>【极" + _loc3_.name + "】</font>用来激活终结技能；" + "\n2、使用后该<font color=\'#CC00FF\'>极" + _loc3_.name + "</font>" + "将被消耗；" + "\n3、确认武魂的星魂石是否已经全部卸下；" + "\n4、神器、封印珠将返还到背包中，器灵，\n铭文，魂解将被销毁;";
            }
         }
      }
      
      public function updatePanel() : void
      {
         var _loc2_:SoulSlotData = SoulSkillControl.getInstance().getCurrentSoul();
         if(!_loc2_)
         {
            m_content.visible = false;
            return;
         }
         var _loc1_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(_loc2_.itemId);
         updateSoul(int(_loc1_.hKeyCostItem[0]));
      }
   }
}

