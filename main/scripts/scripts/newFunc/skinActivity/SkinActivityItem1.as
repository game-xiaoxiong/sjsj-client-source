package newFunc.skinActivity
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.soulSkin.SoulSkinModule;
   import ui.shop.ShopControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   
   public class SkinActivityItem1
   {
      
      private var m_content:MovieClip;
      
      private var m_mcIcon:F_absGrid;
      
      private var m_btnShow:F_button;
      
      private var m_btnBuy:F_button;
      
      private var m_txtSkinName:F_label;
      
      private var m_txtPrice:F_label;
      
      private var m_txtActivityPirce:F_label;
      
      private var m_data:SkinActivityData;
      
      private var _skinData:Object;
      
      private var _skinData1:Object;
      
      private var _skinData2:Object;
      
      private var m_pageIndex:int;
      
      private var m_selectItem:int;
      
      public function SkinActivityItem1(param1:MovieClip)
      {
         super();
         m_content = param1;
         init();
      }
      
      private function init() : void
      {
         m_mcIcon = new F_absGrid(1,m_content["fla_mcIcon"]);
         m_btnShow = new F_button(m_content["fla_btnShow"]);
         m_btnBuy = new F_button(m_content["fla_btnBuy"]);
         m_txtSkinName = new F_label(m_content["fla_textSkinName"]);
         m_txtPrice = new F_label(m_content["fla_textPrice"]);
         m_txtActivityPirce = new F_label(m_content["fla_textActivityPrice"]);
         m_btnShow.addEventListener("click",onShow);
         m_btnBuy.addEventListener("click",onBuy);
      }
      
      public function update(param1:SkinActivityData, param2:int) : void
      {
         if(!param1)
         {
            m_content.visible = false;
            return;
         }
         m_selectItem = param2;
         m_data = param1;
         m_content.visible = true;
         if(m_selectItem == 2)
         {
         }
         if(m_selectItem == 5 || m_selectItem == 2)
         {
            m_mcIcon.alpha = 0;
         }
         var _loc3_:MallData = MallDataControl.getInstance().getMallDataByIndex(m_data.mallID);
         _skinData = SoulSkinModule.getInstance().getFootItemIdDataById(_loc3_.prop.id);
         _skinData1 = SoulSkinModule.getInstance().getSpecialActItemIdDataById(_loc3_.prop.id);
         _skinData2 = SoulSkinModule.getInstance().getHaloItemIdDataById(_loc3_.prop.id);
         m_mcIcon.addOrUpdateIconByPropId(_loc3_.prop.id);
         m_txtSkinName.text = _loc3_.prop.name;
         m_txtPrice.text = _loc3_.price;
         var _loc4_:MallData = MallDataControl.getInstance().getMallDataByIndex(m_data.mallIdActivity);
         m_txtActivityPirce.text = _loc4_.price;
      }
      
      private function onShow(param1:MouseEvent) : void
      {
         switch(m_selectItem - 2)
         {
            case 0:
               SoulSkinModule.LeftFootResId = int(this._skinData["LeftFootResId"]);
               SoulSkinModule.RightFootResId = int(this._skinData["RightFootResId"]);
               SoulSkinModule.footPointX = int(this._skinData["PointX"]);
               SkinActivityControl.getInstance().previewDIY();
               break;
            case 1:
               SoulSkinModule.soulSpecialAct = int(this._skinData1["SoulId"]);
               SoulSkinModule.actId = int(this._skinData1["ActId"]);
               SkinActivityControl.getInstance().previewDIY();
               break;
            case 3:
               SkinActivityControl.getInstance().previewSoulHalo(int(this._skinData2["ResId"]));
         }
      }
      
      private function onBuy(param1:MouseEvent) : void
      {
         var _loc2_:MallData = MallDataControl.getInstance().getMallDataByIndex(m_data.mallIdActivity);
         ShopControl.getInstance().checkAndOpenBuyWindow(_loc2_);
      }
      
      private function setBtnBuyFilter(param1:Boolean) : void
      {
         m_btnBuy.visible = true;
         if(param1)
         {
            m_btnBuy.filters = ColorTool.FILTER_GREY_COLOR;
            m_btnBuy.mouseEnabled = false;
         }
         else
         {
            m_btnBuy.filters = null;
            m_btnBuy.mouseEnabled = true;
         }
      }
   }
}

