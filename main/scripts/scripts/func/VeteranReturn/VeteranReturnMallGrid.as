package func.VeteranReturn
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import net.protocol.mall.MallSend;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class VeteranReturnMallGrid extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_btnBuy:SimpleButton;
      
      private var m_txtPrice:F_label;
      
      private var m_txtName:F_label;
      
      private var m_mcRes:MovieClip;
      
      private var m_grid:F_absGrid;
      
      private var m_data:Object;
      
      private var m_pd:PropBaseData;
      
      private var m_mallData:MallData;
      
      public function VeteranReturnMallGrid(param1:int, param2:MovieClip)
      {
         super();
         m_content = param2;
         m_index = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_txtName = new F_label(m_content["fla_txtName"]);
         m_txtPrice = new F_label(m_content["fla_txtPrice"]);
         m_grid = new F_absGrid(1,m_content["fla_mcGrid"]);
         m_mcRes = m_content["fla_mcRes"];
         m_mcRes.gotoAndStop(1);
         m_btnBuy = m_content["fla_btnBuy"] as SimpleButton;
         this.m_btnBuy.addEventListener("click",onBuyClick);
      }
      
      private function onBuyClick(param1:MouseEvent) : void
      {
         if(!this.m_pd || !this.m_mallData)
         {
            PromptControl.getInstance().autoDestroyText("商品不存在");
            return;
         }
         MallSend.buyItem(0,this.m_mallData.index,1);
      }
      
      public function setData() : void
      {
         this.m_pd = GameData.g_propList.getProp(VeteranReturnShopPanel.GIFT_PACK_ITEM[this.m_index]);
         if(this.m_pd)
         {
            this.m_mallData = MallDataControl.getInstance().getMallDataById(this.m_pd.itemId);
            this.m_txtName.text = this.m_pd.name;
            this.m_grid.addOrUpdateIcon(this.m_pd);
            this.m_txtPrice.text = this.m_mallData.price.toString();
            if(this.m_mallData.sellState == 3)
            {
               this.m_mcRes.gotoAndStop(1);
            }
            else
            {
               this.m_mcRes.gotoAndStop(2);
            }
            this.m_content.visible = true;
         }
         else
         {
            this.m_content.visible = false;
         }
      }
   }
}

