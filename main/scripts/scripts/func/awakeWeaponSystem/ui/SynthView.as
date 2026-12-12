package func.awakeWeaponSystem.ui
{
   import control.MoneyControl;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.propData.PropBaseData;
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.awakeWeaponSystem.WeaponMaterialDataControl;
   import func.awakeWeaponSystem.WeaponSystemControl;
   import func.awakeWeaponSystem.configData.WeaponSynthConfigData;
   import func.awakeWeaponSystem.configData.WeaponSynthConfigDataItem;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import wx.core.UIComponent;
   
   public class SynthView extends CommonSubUI
   {
      
      private var m_txtName:TextField;
      
      private var m_gridParent:F_absGrid;
      
      private var m_gridChildrenVec:Vector.<F_absGrid>;
      
      private var m_txtCost:TextField;
      
      private var m_btnSynth:SimpleButton;
      
      private var m_dataItem:WeaponSynthConfigDataItem;
      
      private var m_txtGridVec:Vector.<TextField>;
      
      private var m_buyBtn:F_button;
      
      private var m_mallData:MallData;
      
      private var m_synthStatus:int = 0;
      
      public function SynthView(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         var _loc4_:int = 0;
         super(param1,param2,param3);
         m_txtName = m_content["fla_txtName"];
         m_gridParent = new F_absGrid(0,m_content["fla_gridParent"]);
         m_gridChildrenVec = new Vector.<F_absGrid>();
         m_txtGridVec = new Vector.<TextField>();
         _loc4_ = 1;
         while(_loc4_ <= 3)
         {
            m_gridChildrenVec.push(new F_absGrid(0,m_content["fla_gridChild" + _loc4_]));
            m_gridChildrenVec[_loc4_ - 1].content.buttonMode = true;
            m_gridChildrenVec[_loc4_ - 1].addEventListener("click",onGridClick);
            m_txtGridVec.push(m_content["fla_txt" + _loc4_]);
            m_txtGridVec[_loc4_ - 1].mouseEnabled = false;
            _loc4_++;
         }
         m_txtCost = m_content["fla_txtCost"];
         m_btnSynth = m_content["fla_btnSynth"];
         m_btnSynth.addEventListener("click",onSynthClick);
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
      
      private function onParentClick(param1:MouseEvent) : void
      {
         (m_parentPanel as MaterialInfoPanel).dumpOrPush(m_dataItem.productProp);
      }
      
      private function onGridClick(param1:MouseEvent) : void
      {
         var _loc2_:int = m_gridChildrenVec.indexOf(F_absGrid(param1.currentTarget));
         (m_parentPanel as MaterialInfoPanel).dumpOrPush(m_dataItem.synthVec[_loc2_]);
      }
      
      private function onSynthClick(param1:MouseEvent) : void
      {
         switch(m_synthStatus)
         {
            case 0:
               WeaponSystemControl.getInstance().requestSynth(m_dataItem.id);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("材料不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("铜币不足");
         }
      }
      
      public function update(param1:PropBaseData = null) : void
      {
         if(param1 != null)
         {
            m_dataItem = WeaponSynthConfigData.getInstance().getItem(param1.itemId);
         }
         if(m_dataItem == null)
         {
            return;
         }
         m_mallData = MallDataControl.getInstance().getMallDataByIdAndMoney(m_dataItem.productProp.itemId,3);
         m_gridParent.addOrUpdateIcon(m_dataItem.productProp);
         updateChildrenGrid();
         m_txtCost.text = m_dataItem.silverCost.toString();
         m_txtName.text = m_dataItem.productProp.name;
         updateBtnByStatus();
         updateTxt();
      }
      
      private function updateTxt() : void
      {
      }
      
      private function updateChildrenGrid() : void
      {
         var _loc3_:int = 0;
         var _loc5_:PropBaseData = null;
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         var _loc4_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < m_dataItem.synthVec.length)
         {
            _loc5_ = m_dataItem.synthVec[_loc3_];
            _loc2_ = int(_loc5_.curHeapNum);
            m_gridChildrenVec[_loc3_].visible = true;
            m_gridChildrenVec[_loc3_].addOrUpdateIcon(_loc5_);
            m_gridChildrenVec[_loc3_].getGridIcon().textVisible = false;
            _loc1_ = WeaponMaterialDataControl.getInstance().getItemCount(_loc5_.itemId);
            if(checkEnough(_loc5_))
            {
               m_txtGridVec[_loc3_].htmlText = "<font color=\'#00ff00\'>" + _loc1_ + "/" + _loc2_ + "</font>";
               m_gridChildrenVec[_loc3_].content.filters = [];
            }
            else
            {
               m_txtGridVec[_loc3_].htmlText = "<font color=\'#ffffff\'>" + _loc1_ + "/" + _loc2_ + "</font>";
               m_gridChildrenVec[_loc3_].content.filters = ColorTool.FILTER_GREY_COLOR;
            }
            _loc3_++;
         }
         _loc4_ = int(m_dataItem.synthVec.length);
         while(_loc4_ < m_gridChildrenVec.length)
         {
            m_gridChildrenVec[_loc4_].visible = false;
            _loc4_++;
         }
      }
      
      private function checkEnough(param1:PropBaseData, param2:int = 0) : Boolean
      {
         if(WeaponMaterialDataControl.getInstance().getItemCount(param1.itemId) + param2 >= param1.curHeapNum)
         {
            return true;
         }
         return false;
      }
      
      private function getSynthStatus(param1:Boolean = false) : void
      {
         var _loc2_:int = 0;
         m_synthStatus = 0;
         if(MoneyControl.getInstance().copper < m_dataItem.silverCost)
         {
            m_synthStatus = 2;
         }
         _loc2_ = 0;
         while(_loc2_ < m_dataItem.synthVec.length)
         {
            if(!checkEnough(m_dataItem.synthVec[_loc2_]))
            {
               m_synthStatus = 1;
            }
            _loc2_++;
         }
      }
      
      private function updateBtnByStatus() : void
      {
         getSynthStatus();
         if(m_synthStatus != 0)
         {
            m_btnSynth.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            m_btnSynth.filters = [];
         }
      }
   }
}

