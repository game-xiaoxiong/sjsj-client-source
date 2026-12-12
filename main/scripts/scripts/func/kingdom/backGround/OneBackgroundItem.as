package func.kingdom.backGround
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import net.protocol.kingdom.KingdomSend;
   import ui.shop.ShopControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.DateManage;
   
   public class OneBackgroundItem
   {
      
      private var m_content:MovieClip;
      
      private var m_grid:F_absGrid;
      
      private var m_restTime:F_label;
      
      private var m_btnUse:F_button;
      
      private var m_btnNotUse:SimpleButton;
      
      private var m_data:KingdomBackGroundData;
      
      private var m_btnBuy:F_button;
      
      private var m_mallData:MallData;
      
      public function OneBackgroundItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_grid = new F_absGrid(0,m_content["fla_itemGrid"]);
         m_restTime = new F_label(m_content["fla_textRestTime"]);
         m_btnUse = new F_button(m_content["fla_btnUse"]);
         m_btnBuy = new F_button(m_content["fla_btnBuy"]);
         m_btnNotUse = m_content["fla_btnNotUse"];
         m_btnUse.addEventListener("click",onChangeBg);
         m_btnNotUse.addEventListener("click",onNotUse);
         m_btnBuy.addEventListener("click",onBuy);
      }
      
      public function onNotUse(param1:MouseEvent) : void
      {
         KingdomSend.requestChangeBackground(m_data.Type,0);
      }
      
      public function onChangeBg(param1:MouseEvent) : void
      {
         if(m_data)
         {
            KingdomSend.requestChangeBackground(m_data.Type,m_data.id);
         }
         else
         {
            KingdomSend.requestChangeBackground(m_data.Type,0);
         }
      }
      
      public function setData(param1:KingdomBackGroundData) : void
      {
         var _loc2_:MallData = null;
         m_data = param1;
         if(!m_data)
         {
            m_btnUse.visible = false;
            m_btnNotUse.visible = false;
            m_btnBuy.visible = false;
            m_restTime.text = "不存在";
            m_grid.addOrUpdateIcon(null);
            return;
         }
         var _loc3_:PropBaseData = GameData.g_propList.getProp(m_data.id);
         if(_loc3_)
         {
            m_grid.addOrUpdateIcon(_loc3_);
         }
         m_btnBuy.visible = false;
         if(DateManage.getInstance().getTime().time / 1000 > m_data.time)
         {
            _loc2_ = MallDataControl.getInstance().getMallDataById(m_data.id);
            if(_loc2_ != null)
            {
               m_restTime.text = "";
               m_btnBuy.visible = true;
            }
            else
            {
               m_restTime.text = "未获得";
            }
            m_btnUse.visible = false;
            m_btnNotUse.visible = false;
            m_grid.getSelf().filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            m_restTime.text = "剩余" + (int((m_data.time - DateManage.getInstance().getTime().time / 1000) / 3600 / 24 + 1)) + "天";
            if(m_data.isUsing)
            {
               m_btnUse.visible = false;
               m_btnNotUse.visible = true;
            }
            else
            {
               m_btnUse.visible = true;
               m_btnNotUse.visible = false;
            }
            m_grid.getSelf().filters = null;
         }
      }
      
      private function onBuy(param1:MouseEvent) : void
      {
         m_mallData = MallDataControl.getInstance().getMallDataById(m_data.id);
         if(m_mallData == null)
         {
            return;
         }
         var _loc2_:PropBaseData = m_mallData.prop;
         ShopControl.getInstance().openBuyWindow(_loc2_,2,0,m_mallData,true);
      }
   }
}

