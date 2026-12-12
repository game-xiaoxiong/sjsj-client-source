package ui.godcatch
{
   import data.GameData;
   import data.propData.PropBaseData;
   import data.propData.WeaponGhostData;
   import flash.display.MovieClip;
   import ui.properties.TypeSetting;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class AppraisalGodItem
   {
      
      private var m_mcItem:MovieClip;
      
      private var m_vecGrid:F_absGrid;
      
      private var m_vecTxt:F_label;
      
      public function AppraisalGodItem(param1:MovieClip)
      {
         super();
         m_mcItem = param1;
         initItem();
      }
      
      private function initItem() : void
      {
         m_vecGrid = new F_absGrid(0,m_mcItem["fla_mcGrid"]);
         m_vecTxt = new F_label(m_mcItem["fla_txtName"]);
         m_vecTxt.text = "";
      }
      
      public function updateData(param1:AppraisalGodData) : void
      {
         var _loc6_:PropBaseData = null;
         var _loc4_:WeaponGhostData = null;
         var _loc5_:CatchGodData = null;
         var _loc2_:int = 0;
         var _loc3_:String = null;
         if(param1 == null)
         {
            m_mcItem.visible = false;
            return;
         }
         m_mcItem.visible = true;
         if(m_vecGrid && m_vecGrid.Icon)
         {
            m_vecGrid.Icon.showQualityEff = false;
         }
         if(param1.God > 0)
         {
            _loc4_ = GameData.g_weaponGhostList.getProp(param1.God);
            _loc4_.level = 1;
            _loc4_.actId += 1;
            _loc4_.soulId = GodCatchControl.instance.iSeletedSoulId;
            m_vecGrid.addOrUpdateIcon(_loc4_);
            m_vecTxt.htmlText = TypeSetting.nameQuality(_loc4_.name,_loc4_.quality);
         }
         else
         {
            _loc5_ = GodCatchControl.instance.getCatchGodDataBySoulId(GodCatchControl.instance.iSeletedSoulId);
            _loc2_ = 0;
            for each(var _loc7_:Array in _loc5_.Patch)
            {
               if(_loc7_[0] == param1.Quality)
               {
                  _loc6_ = GameData.g_propList.getProp(_loc7_[1]);
                  _loc6_.curHeapNum = 1;
                  m_vecGrid.addOrUpdateIcon(_loc6_);
                  _loc2_ = int(_loc7_[0]);
               }
            }
            if(_loc2_ > 0)
            {
               _loc3_ = TypeSetting.nameQuality("未知",_loc2_);
               m_vecTxt.htmlText = _loc3_;
            }
            else
            {
               m_vecTxt.htmlText = "未知";
            }
         }
      }
      
      public function updateIcon(param1:int) : void
      {
         if(m_vecGrid)
         {
            m_vecGrid.render(param1);
         }
      }
   }
}

