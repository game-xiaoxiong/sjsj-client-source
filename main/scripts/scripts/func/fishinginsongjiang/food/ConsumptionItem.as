package func.fishinginsongjiang.food
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import func.fishinginsongjiang.FishingInSongJiangControll;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class ConsumptionItem
   {
      
      private var m_mcView:MovieClip;
      
      private var m_grid:F_absGrid;
      
      private var m_txtHas:F_label;
      
      private var m_txtUse:F_label;
      
      private var m_iHas:int;
      
      private var m_iUse:int;
      
      private var m_iItemId:int;
      
      private var m_bIsCan:Boolean;
      
      public function ConsumptionItem(param1:MovieClip)
      {
         super();
         m_mcView = param1;
         initView();
      }
      
      private function initView() : void
      {
         m_grid = new F_absGrid(1,m_mcView["fla_mcGridConsumption0"]);
         m_txtHas = new F_label(m_mcView["fla_txtUse"]);
         m_txtUse = new F_label(m_mcView["fla_txtHas"]);
      }
      
      public function initData(param1:String) : void
      {
         var _loc3_:PropBaseData = null;
         if(param1 == null || param1 == "")
         {
            return;
         }
         var _loc2_:Array = param1.split(/,/);
         if(_loc2_ && _loc2_.length >= 2)
         {
            m_iItemId = _loc2_[0];
            m_iUse = _loc2_[1];
            _loc3_ = GameData.g_propList.getProp(m_iItemId);
            _loc3_.curHeapNum = 1;
            m_grid.addOrUpdateIcon(_loc3_);
            m_txtUse.text = "/" + m_iUse;
            updateData();
         }
      }
      
      public function updateData() : void
      {
         if(m_iItemId <= 0)
         {
            m_bIsCan = true;
            m_mcView.visible = false;
            return;
         }
         m_mcView.visible = true;
         m_iHas = FishingInSongJiangControll.instance.getResNum(m_iItemId);
         if(m_iHas >= m_iUse)
         {
            m_txtHas.htmlText = "<font color=\'#00FF00\'>" + m_iHas + "</font>";
            m_bIsCan = true;
         }
         else
         {
            m_txtHas.htmlText = m_iHas;
            m_bIsCan = false;
         }
      }
      
      public function isCan() : Boolean
      {
         return m_bIsCan;
      }
   }
}

