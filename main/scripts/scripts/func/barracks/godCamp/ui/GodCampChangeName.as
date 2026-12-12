package func.barracks.godCamp.ui
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonInputText;
   import ui.shop.ShopControl;
   
   public class GodCampChangeName extends GodCampBasePanel
   {
      
      private var m_btnBuy:SimpleButton;
      
      private var m_txtCurName:TextField;
      
      private var m_txtInputName:CommonInputText;
      
      private var m_btnConfirm:GodCampFuncBtn;
      
      public function GodCampChangeName(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_txtCurName = m_mainView["fla_txtCurName"];
         m_txtInputName = new CommonInputText(m_mainView["fla_txtInput"],this,0,"请输入...");
         m_btnConfirm = new GodCampFuncBtn(m_mainView["fla_btnConfirm"],0);
         m_btnConfirm.updateParamArr(m_txtInputName);
         m_btnBuy = m_mainView["fla_btnBuy"];
         m_btnBuy.addEventListener("click",onBuyClick);
      }
      
      private function onBuyClick(param1:MouseEvent = null) : void
      {
         ShopControl.getInstance().openBuyItemWindowByIndex(1029);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         moveable = true;
         resourceName = "GodCamp";
         mainViewClass = "GodCamp_ChangeName_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         m_txtCurName.text = m_funcData.godCampName;
      }
   }
}

