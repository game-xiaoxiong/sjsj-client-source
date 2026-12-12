package func.treasureCat
{
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   
   public class TreasureCatSelectPanel extends CommonWindow
   {
      
      private var m_btnBuy:SimpleButton;
      
      private var m_txtDisCountPrice:TextField;
      
      private var m_txtCurrentDis:TextField;
      
      private var m_txtNextDis:TextField;
      
      private var m_txtNeedGold:TextField;
      
      private var m_goodList:Vector.<SelectItem>;
      
      private var m_btnDelete:SimpleButton;
      
      private var m_all:MovieClip;
      
      private var m_selectBoxIndex:int;
      
      private var m_checkboxGroup:MovieClip;
      
      private var m_normal:MovieClip;
      
      private var m_select:MovieClip;
      
      public var _alert:Boolean = false;
      
      public function TreasureCatSelectPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:SelectItem = null;
         super.abs_initChildrenName();
         m_txtDisCountPrice = m_mainView["fla_txtDiscountPrice"];
         m_txtCurrentDis = m_mainView["fla_txtCurrentDiscount"];
         m_txtNextDis = m_mainView["fla_txtNextDiscount"];
         m_txtNeedGold = m_mainView["fla_txtNeedGold"];
         m_btnBuy = m_mainView["fla_btnBuy"];
         m_btnBuy.addEventListener("click",onBuy);
         m_btnDelete = m_mainView["fla_btnDelete"];
         m_btnDelete.addEventListener("click",onDelete);
         m_all = m_mainView["fla_btnAll"];
         m_goodList = new Vector.<SelectItem>();
         _loc1_ = 0;
         while(_loc1_ < 16)
         {
            _loc2_ = new SelectItem(m_mainView["fla_mcSelectItem" + _loc1_] as MovieClip,int(_loc1_ + 1));
            m_goodList[_loc1_] = _loc2_;
            m_goodList[_loc1_].setShow(false);
            _loc1_++;
         }
         m_checkboxGroup = m_mainView["fla_checkBoxAll"] as MovieClip;
         m_checkboxGroup.addEventListener("click",onSelect);
         m_normal = m_checkboxGroup["normal"];
         m_normal.visible = false;
         m_select = m_checkboxGroup["select"];
         m_select.visible = false;
         m_selectBoxIndex = 1;
      }
      
      private function onBuy(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         if(!_alert)
         {
            _loc3_ = "你确认要购买这些商品吗？";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"提示",2,confirmClickCancel);
            _loc2_.checkLabel = "本次登录不再提示";
            _loc2_.checkBoxCallBack = onCheckBoxCallBack;
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
         else
         {
            TreasureCatSend.requestBuy();
         }
      }
      
      private function onDelete(param1:MouseEvent) : void
      {
         TreasureCatSend.requestClearCart();
      }
      
      private function confirmClickCancel() : void
      {
         TreasureCatSend.requestBuy();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "TreasureCat";
         mainViewClass = "SJ_TreasureCatPanel_Select";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         _loc1_ = 0;
         while(_loc1_ < 16)
         {
            m_goodList[_loc1_].setShow(false);
            _loc1_++;
         }
         if(TreasureCatControl.getInstance().originalTotalPrice < 51)
         {
            m_txtCurrentDis.text = "暂无";
         }
         else
         {
            m_txtCurrentDis.text = TreasureCatControl.getInstance().currentDiscount + "%";
         }
         m_txtDisCountPrice.text = TreasureCatControl.getInstance().totalPrice;
         m_txtNextDis.text = TreasureCatControl.getInstance().nextDiscount + "%";
         m_txtNeedGold.text = TreasureCatControl.getInstance().needAddGold;
         m_btnBuy.enabled = TreasureCatControl.getInstance().totalPrice > 0;
         if(TreasureCatControl.getInstance().totalPrice > 0)
         {
            m_btnBuy.filters = [];
         }
         else
         {
            m_btnBuy.filters = F_button.FILTER_GREY_COLOR;
         }
         if(m_selectBoxIndex)
         {
            m_select.visible = true;
            m_normal.visible = false;
         }
         else
         {
            m_select.visible = false;
            m_normal.visible = true;
         }
         this.refreshView();
      }
      
      private function refreshView() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = TreasureCatControl.getInstance().m_cartGoodList;
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            m_goodList[_loc2_].setShow(true);
            m_goodList[_loc2_].setData(_loc1_[_loc2_]);
            _loc2_++;
         }
      }
      
      private function onCheckBoxCallBack(param1:Boolean) : void
      {
         _alert = param1;
      }
      
      private function onSelect(param1:MouseEvent) : void
      {
         m_selectBoxIndex = !m_selectBoxIndex;
         TreasureCatSend.requestSelect(0,m_selectBoxIndex);
      }
   }
}

