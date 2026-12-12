package func.awakeWeaponSystem.ui
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.propData.PropBaseData;
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.awakeWeaponSystem.WeaponMaterialDataControl;
   import func.awakeWeaponSystem.WeaponSystemControl;
   import func.awakeWeaponSystem.configData.WeaponMaterialConfigData;
   import func.awakeWeaponSystem.configData.WeaponMaterialConfigDataItem;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class JumpView extends CommonSubUI
   {
      
      private var m_txtName:F_label;
      
      private var m_grid:F_absGrid;
      
      private var m_btnBack:SimpleButton;
      
      private var m_curHave:TextField;
      
      private var m_jumpPointVec:Vector.<JumpPoint>;
      
      private var m_buyBtn:F_button;
      
      private var m_mallData:MallData;
      
      private var m_curProp:PropBaseData;
      
      public function JumpView(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         var _loc4_:int = 0;
         super(param1,param2,param3);
         m_txtName = new F_label(m_content["fla_txtName"]);
         m_grid = new F_absGrid(0,m_content["fla_grid"]);
         m_curHave = m_content["fla_txtCurNum"];
         m_btnBack = m_content["fla_btnBack"];
         m_btnBack.addEventListener("click",onBackClick);
         m_jumpPointVec = new Vector.<JumpPoint>();
         _loc4_ = 1;
         while(_loc4_ <= 3)
         {
            m_jumpPointVec.push(new JumpPoint(m_content["fla_jumpPoint" + _loc4_],m_parentPanel,_loc4_));
            _loc4_++;
         }
         m_buyBtn = new F_button(m_content["fla_btnBuy"]);
         m_buyBtn.addEventListener("click",onBuyBtnClick);
      }
      
      private function onBuyBtnClick(param1:MouseEvent) : void
      {
         if(!m_mallData)
         {
            PromptControl.getInstance().autoDestroyText("商品配置不存在");
            return;
         }
         ShopControl.getInstance().openBuyWindow(m_mallData.prop,2,0,m_mallData,true);
      }
      
      private function onBackClick(param1:MouseEvent) : void
      {
         (m_parentPanel as MaterialInfoPanel).backStep(m_curProp);
      }
      
      public function update(param1:PropBaseData) : void
      {
         m_curProp = param1;
         var _loc2_:WeaponMaterialConfigDataItem = WeaponMaterialConfigData.getInstance().getItem(m_curProp.itemId);
         m_mallData = MallDataControl.getInstance().getMallDataByIdAndMoney(m_curProp.itemId,3);
         m_txtName.text = m_curProp.name;
         m_grid.addOrUpdateIcon(m_curProp);
         m_curHave.text = WeaponMaterialDataControl.getInstance().getItemCount(m_curProp.itemId).toString();
         if(WeaponSystemControl.getInstance().stepList.length <= 0)
         {
            m_btnBack.visible = false;
         }
         else
         {
            m_btnBack.visible = true;
         }
         updateJumpPoint(_loc2_);
      }
      
      private function updateJumpPoint(param1:WeaponMaterialConfigDataItem) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.jumpPointVec.length)
         {
            m_jumpPointVec[_loc2_].visible = true;
            m_jumpPointVec[_loc2_].update(param1.jumpPointVec[_loc2_].jumpArg1);
            _loc2_++;
         }
         _loc3_ = int(param1.jumpPointVec.length);
         while(_loc3_ < 3)
         {
            m_jumpPointVec[_loc3_].visible = false;
            _loc3_++;
         }
      }
   }
}

