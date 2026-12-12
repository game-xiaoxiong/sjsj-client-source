package func.BeastRace
{
   import data.PackRewardConfigData;
   import data.PackRewardConfigDataItem;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class BeastRaceNormalRewardGrid extends UIComponent
   {
      
      private var m_view:MovieClip;
      
      private var m_descTxt:F_label;
      
      private var m_nameTxt:F_label;
      
      private var m_mcHoder:F_absGrid;
      
      private var m_getBtn:SimpleButton;
      
      private var m_mcGet:MovieClip;
      
      private var m_status:int = 2;
      
      private var m_stage:int;
      
      private var m_reward:int = 0;
      
      private var m_get:Boolean;
      
      private var m_packId:int;
      
      public function BeastRaceNormalRewardGrid(param1:MovieClip)
      {
         super();
         m_view = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_descTxt = new F_label(m_view["fla_txtDesc"]);
         m_mcHoder = new F_absGrid(1,m_view["fla_mcIconHolder"]);
         m_mcGet = m_view["fla_mcGet"] as MovieClip;
         m_mcGet.visible = false;
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:PropBaseData = null;
         m_packId = int(param1.Pack);
         var _loc3_:PackRewardConfigDataItem = PackRewardConfigData.getInstance().getItem(m_packId);
         if(_loc3_ && _loc3_.rawList && _loc3_.rawList.length > 0)
         {
            _loc2_ = _loc3_.rawList[0];
         }
         if(_loc2_)
         {
            m_mcHoder.addOrUpdateIcon(_loc2_);
         }
         m_descTxt.text = param1.Desc;
         this.refreshStatus();
      }
      
      public function refreshStatus() : void
      {
         m_mcGet.visible = checkRewardStatus();
      }
      
      private function checkRewardStatus() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:Array = BeastRaceControl.getInstance().normalRewardStatusList;
         var _loc3_:int = int(_loc1_.length);
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            if(_loc1_[_loc2_] == m_packId)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
   }
}

