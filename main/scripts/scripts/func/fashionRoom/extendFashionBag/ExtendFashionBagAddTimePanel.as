package func.fashionRoom.extendFashionBag
{
   import cfg.Global;
   import data.GameData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.checkBox.F_checkBoxGroup;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class ExtendFashionBagAddTimePanel extends F_window
   {
      
      private static const CHECK_BOX_NUM:int = 2;
      
      private static const NEED_ENERGY:int = 1000;
      
      private static const BASE_TIME:int = 7;
      
      private var m_textRestDay:F_label;
      
      private var m_textCostEnergy:F_label;
      
      private var m_textDayDescribe:F_label;
      
      private var m_btnConfirm:F_button;
      
      private var m_btnCancel:F_button;
      
      private var m_checkBox:F_checkBoxGroup;
      
      private var m_selectedId:int = -1;
      
      public function ExtendFashionBagAddTimePanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["ExtendBackPack"];
      }
      
      override public function show() : void
      {
         super.show();
         this.x = 355;
         this.y = 144;
         Global.g_LocalEvents.addEventListener("NOW_EXP_CHANGED",onEnergyChange);
         if(!m_loadCompleted)
         {
            return;
         }
         refresh();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_ExtendFashionBackPack_AddTime_Mc") as MovieClip;
         initName();
         initListener();
         super.createChildren();
         this.refresh();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_textRestDay = new F_label(m_mainView["fla_textRestDay"] as TextField);
         m_textCostEnergy = new F_label(m_mainView["fla_textCostEnergy"] as TextField);
         m_textDayDescribe = new F_label(m_mainView["fla_textDayDescribe"] as TextField);
         m_checkBox = new F_checkBoxGroup();
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            m_checkBox.pushCheckBoxMc(m_mainView["fla_mcSelect" + _loc1_] as MovieClip);
            _loc1_++;
         }
         m_checkBox.selectLimit = 1;
         m_checkBox.selectItem(1);
         m_btnConfirm = new F_button(m_mainView["fla_btnConfirm"] as SimpleButton);
         m_btnCancel = new F_button(m_mainView["fla_btnCancel"] as SimpleButton);
      }
      
      private function initListener() : void
      {
         m_btnConfirm.addEventListener("click",onConfirm);
         m_btnCancel.addEventListener("click",onCancel);
         m_checkBox.addEventListener("click",onClickCheckBox);
      }
      
      private function onClickCheckBox(param1:MouseEvent) : void
      {
         this.refreshEnergy();
      }
      
      private function onCancel(param1:MouseEvent) : void
      {
         this.windowClose();
      }
      
      private function onConfirm(param1:MouseEvent) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:int = int(this.m_checkBox.firstSelectedItem());
         if(_loc3_ > 0)
         {
            _loc4_ = _loc3_ * 7 * 1000;
            _loc2_ = int(GameData.me.nowExp);
            if(_loc4_ > _loc2_)
            {
               PromptControl.getInstance().autoDestroyText("你的能量不足,通关战魂殿和副本可以获得能量");
               return;
            }
            _loc5_ = _loc3_ * 7;
            ExtendFashionBagControl.getInstance().requestAddTime(_loc5_);
            this.windowClose();
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("你还没有选择要续期的天数");
         }
      }
      
      public function refresh() : void
      {
         var _loc1_:int = ExtendFashionBagControl.getInstance().restDay;
         var _loc2_:int = ExtendFashionBagControl.getInstance().status;
         if(_loc1_ == -2)
         {
            this.m_textDayDescribe.visible = false;
            this.m_textRestDay.text = "未充能";
         }
         else if(_loc1_ == -1)
         {
            this.m_textDayDescribe.visible = false;
            this.m_textRestDay.text = "已过期";
         }
         else
         {
            this.m_textDayDescribe.visible = true;
            this.m_textRestDay.text = _loc1_.toString();
         }
         this.refreshEnergy(true);
      }
      
      public function refreshEnergy(param1:Boolean = false) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = int(this.m_checkBox.firstSelectedItem());
         if(param1 || m_selectedId != _loc3_)
         {
            m_selectedId = _loc3_;
            _loc4_ = _loc3_ * 7 * 1000;
            _loc2_ = int(GameData.me.nowExp);
            if(_loc4_ < _loc2_)
            {
               this.m_textCostEnergy.htmlText = "<font color=\'#0000ff\'>" + _loc4_ + "/" + _loc2_ + "</font>";
            }
            else
            {
               this.m_textCostEnergy.htmlText = "<font color=\'#ff0000\'>" + _loc4_ + "/" + _loc2_ + "</font>";
            }
         }
      }
      
      override public function hide() : void
      {
         super.hide();
         Global.g_LocalEvents.removeEventListener("NOW_EXP_CHANGED",onEnergyChange);
         this.m_checkBox.selectItem(1);
      }
      
      private function onEnergyChange(param1:LocalEvent) : void
      {
         this.refreshEnergy(true);
      }
   }
}

