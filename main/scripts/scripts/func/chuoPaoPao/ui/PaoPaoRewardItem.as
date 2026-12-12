package func.chuoPaoPao.ui
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.utils.Dictionary;
   import func.chuoPaoPao.ChuoPaoPaoControl;
   import func.chuoPaoPao.data.PaoPaoConfigData;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   
   public class PaoPaoRewardItem
   {
      
      private var m_content:MovieClip;
      
      private var m_id:int;
      
      private var m_txtCount:TextField;
      
      private var m_grid:F_absGrid;
      
      private var m_count:int;
      
      public function PaoPaoRewardItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_id = param2;
         m_txtCount = m_content["fla_txtCount"] as TextField;
         m_txtCount.text = "x0";
         m_grid = new F_absGrid(m_id,m_content["fla_grid"]);
         ChuoPaoPaoControl.getInstance().pushRewardPoint(m_id,new Point(m_content.x,m_content.y));
         initRewardItem();
      }
      
      private function initRewardItem() : void
      {
         var _loc1_:int = PaoPaoConfigData.getInstance().getRewardIdByUiIndex(m_id);
         var _loc2_:PropBaseData = GameData.g_propList.getProp(_loc1_);
         m_grid.addOrUpdateIcon(_loc2_);
         m_grid.content.filters = ColorTool.FILTER_GREY_COLOR;
      }
      
      public function update(param1:Boolean = false) : void
      {
         var _loc5_:PropBaseData = null;
         var _loc4_:int = PaoPaoConfigData.getInstance().getRewardIdByUiIndex(m_id);
         var _loc3_:Dictionary = ChuoPaoPaoControl.getInstance().funcData.currentRewardPool;
         for(var _loc2_ in _loc3_)
         {
            if(_loc2_ == _loc4_)
            {
               if(m_count != _loc3_[_loc2_])
               {
                  (m_content["fla_grid"] as MovieClip).gotoAndPlay(1);
               }
               if(_loc3_[_loc2_] - m_count > 1 && param1 == false)
               {
                  m_count = m_count + 1;
               }
               else
               {
                  m_count = _loc3_[_loc2_];
               }
               if(m_count == 0)
               {
                  initRewardItem();
               }
               else
               {
                  switch(int((_loc5_ = GameData.g_propList.getProp(_loc4_)).itemId) - 1)
                  {
                     case 0:
                        _loc5_.curHeapNum = 500;
                        break;
                     case 4:
                        _loc5_.curHeapNum = 200;
                  }
                  m_grid.addOrUpdateIcon(_loc5_);
                  m_grid.content.filters = [];
               }
               m_txtCount.text = "x" + m_count.toString();
               return;
            }
         }
      }
   }
}

