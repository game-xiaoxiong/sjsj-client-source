package func.mallActivity.tryFashion
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.propData.PropFitData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.shop.ShopControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   
   public class MallTryRecordItem
   {
      
      protected var m_content:MovieClip;
      
      private var m_icon:F_absGrid;
      
      private var m_btnBuy:F_button;
      
      private var m_index:int;
      
      private var m_data:MallData;
      
      public function MallTryRecordItem(param1:int, param2:MovieClip)
      {
         super();
         m_content = param2;
         m_index = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_icon = new F_absGrid(m_index,m_content["fla_mcIcon"] as MovieClip);
         m_icon.buttonMode = true;
         m_icon.addEventListener("click",onClickItem);
         m_btnBuy = new F_button(m_content["fla_btnBuy"] as SimpleButton);
         m_btnBuy.addEventListener("click",onClickBuy);
      }
      
      public function resetData(param1:MallData = null) : void
      {
         m_data = param1;
         if(m_data == null)
         {
            m_icon.addOrUpdateIcon(null);
            return;
         }
         m_icon.addOrUpdateIcon(m_data.prop);
      }
      
      private function onClickItem(param1:MouseEvent) : void
      {
         var _loc4_:Array = null;
         var _loc5_:String = null;
         var _loc2_:MallData = null;
         var _loc3_:int = 0;
         if(m_data == null)
         {
            return;
         }
         if(m_data.prop.ItemKind1 == 1)
         {
            MallTryFashionControl.getInstance().setTryFashionData(m_data);
            MallTryFashionControl.getInstance().suit = null;
         }
         else
         {
            _loc4_ = (m_data.prop as PropFitData).descString;
            MallTryFashionControl.getInstance().clearTryOnData();
            MallTryFashionControl.getInstance().suit = m_data;
            for each(_loc5_ in _loc4_)
            {
               _loc3_ = int(_loc5_.split(",")[0]);
               _loc2_ = MallDataControl.getInstance().getMallDataById(_loc3_);
               MallTryFashionControl.getInstance().setTryFashionData(_loc2_);
            }
         }
      }
      
      private function onClickBuy(param1:MouseEvent) : void
      {
         if(m_data == null)
         {
            return;
         }
         ShopControl.getInstance().openBuyWindow(m_data.prop,0,0,m_data,true);
      }
   }
}

