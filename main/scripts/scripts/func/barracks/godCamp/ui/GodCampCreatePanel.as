package func.barracks.godCamp.ui
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonCheckBox;
   import ui.commonComponent.CommonCheckBoxGroup;
   import ui.commonComponent.CommonInputText;
   import ui.shop.ShopControl;
   
   public class GodCampCreatePanel extends GodCampBasePanel
   {
      
      private var m_txtCampName:CommonInputText;
      
      private var m_checkBoxGroup:CommonCheckBoxGroup;
      
      private var m_checkBoxVec:Vector.<CommonCheckBox>;
      
      private var m_btnBuy:SimpleButton;
      
      private var m_btnCreate:GodCampFuncBtn;
      
      private var m_createWay:int = 1;
      
      public function GodCampCreatePanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_checkBoxGroup = new CommonCheckBoxGroup();
         m_checkBoxGroup.groupType = 0;
         m_checkBoxVec = new Vector.<CommonCheckBox>();
         m_txtCampName = new CommonInputText(m_mainView["fla_txtCampName"],this,0);
         m_txtCampName.restrict = "a-zA-Z0-9一-龥";
         m_txtCampName.maxChar = 6;
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            m_checkBoxVec.push(new CommonCheckBox(m_mainView["fla_checkBox" + _loc1_]));
            m_checkBoxGroup.pushCheckBox(m_checkBoxVec[_loc1_ - 1]);
            _loc1_++;
         }
         m_btnBuy = m_mainView["fla_btnBuy"];
         m_btnBuy.addEventListener("click",onBuyClick);
         m_btnCreate = new GodCampFuncBtn(m_mainView["fla_btnCreate"],19,this);
         m_btnCreate.updateParamArr(m_txtCampName,m_checkBoxGroup);
      }
      
      private function onBuyClick(param1:MouseEvent) : void
      {
         ShopControl.getInstance().openBuyItemWindowByIndex(1028);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "GodCamp_Create";
         mainViewClass = "GodCamp_Create_Mc";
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
      }
   }
}

