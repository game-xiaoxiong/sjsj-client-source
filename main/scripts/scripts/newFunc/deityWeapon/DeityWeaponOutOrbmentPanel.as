package newFunc.deityWeapon
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.awakeWeaponSystem.WeaponMaterialDataControl;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   
   public class DeityWeaponOutOrbmentPanel extends CommonWindow
   {
      
      public static var OUT_STONE_ITEM:int = 540036;
      
      private var m_txtMsg:F_label;
      
      private var m_btnOK:F_button;
      
      private var m_btnCancel:F_button;
      
      private var m_pd:PropBaseData;
      
      private var m_mcGrid:F_absGrid;
      
      private var m_stoneEnough:Boolean;
      
      public var m_data:Object;
      
      public function DeityWeaponOutOrbmentPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mainView.y = 220;
         m_mainView.x = 455;
         m_btnOK = new F_button(m_mainView["fla_btnOK"] as SimpleButton);
         m_btnOK.addEventListener("click",clickOK);
         m_btnCancel = new F_button(m_mainView["fla_btnOK"] as SimpleButton);
         m_btnCancel.addEventListener("click",clickCancel);
         m_txtMsg = new F_label(m_mainView["fla_txtMsg"] as TextField);
         this.m_pd = GameData.g_propList.getProp(OUT_STONE_ITEM);
         m_mcGrid = new F_absGrid(1,m_mainView["fla_mcGrid"]);
         m_mcGrid.addOrUpdateIcon(this.m_pd);
         this.update();
      }
      
      private function clickOK(param1:MouseEvent) : void
      {
         var _loc3_:PropBaseData = null;
         var _loc2_:MallData = null;
         if(!this.m_stoneEnough)
         {
            PromptControl.getInstance().autoDestroyText("魂石拆卸符不足");
            _loc3_ = GameData.g_propList.getProp(OUT_STONE_ITEM);
            _loc2_ = MallDataControl.getInstance().getMallDataById(OUT_STONE_ITEM);
            ShopControl.getInstance().openBuyWindow(_loc3_,0,0,_loc2_,true);
            return;
         }
         DeityWeaponSend.sendOutOrbment(this.m_data);
      }
      
      private function clickCancel(param1:MouseEvent) : void
      {
         hide();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SoulInfoPanel";
         mainViewClass = "SJ_PutOut_Orbment_Mc";
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(m_mainView)
         {
            m_txtMsg.htmlText = "你确定要消耗<font color=\'#ff0000\'>1个" + this.m_pd.name + "</font>卸下【" + this.m_data.orbment + "】星魂石吗？";
            _loc1_ = WeaponMaterialDataControl.getInstance().getItemCount(OUT_STONE_ITEM);
            m_mcGrid.setForceIconText(_loc1_ + "/1");
            if(_loc1_ >= 1)
            {
               m_stoneEnough = true;
               m_mcGrid.content.filters = null;
            }
            else
            {
               m_stoneEnough = false;
               m_mcGrid.content.filters = ColorTool.FILTER_GREY_COLOR;
            }
         }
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
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         this.update();
      }
   }
}

