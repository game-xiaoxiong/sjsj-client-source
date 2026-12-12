package func.barracks.godCamp.teamRank
{
   import data.GameData;
   import data.PlayerData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.options.OptionsControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.StringUtil;
   import wx.core.UIComponent;
   
   public class CampRankGrid extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_txtName:F_label;
      
      private var m_txtCount:F_label;
      
      private var m_txtRank:F_label;
      
      private var m_grid:F_absGrid;
      
      private var m_index:int;
      
      private var m_data:Array;
      
      private var m_pd:PropBaseData;
      
      public function CampRankGrid(param1:int, param2:MovieClip)
      {
         super();
         m_content = param2;
         m_index = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         this.m_content.visible = false;
         m_txtName = new F_label(m_content["fla_txtName"]);
         m_txtRank = new F_label(m_content["fla_txtRank"]);
         m_txtCount = new F_label(m_content["fla_txtValue"]);
         m_grid = new F_absGrid(1,m_content["fla_mcItem"]);
         m_txtName.textField.mouseEnabled = true;
         m_txtName.textField.selectable = false;
         m_txtName.textField.addEventListener("click",onShowOption);
      }
      
      private function onShowOption(param1:MouseEvent) : void
      {
         var _loc2_:PlayerData = null;
         if(m_data)
         {
            _loc2_ = new PlayerData();
            _loc2_.id = m_data[1];
            _loc2_.name = m_data[2];
            OptionsControl.getInstance().showList(3,_loc2_);
         }
      }
      
      private function getPlayerLink(param1:String) : String
      {
         var _loc2_:String = "<a href=\"event:" + ("0," + param1) + "\">";
         var _loc3_:String = "</a>";
         return _loc2_ + param1 + _loc3_;
      }
      
      public function setData(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:Object = null;
         m_data = param1;
         if(param1)
         {
            this.m_txtName.htmlText = getPlayerLink(param1[2]);
            this.m_txtCount.text = param1[3];
            _loc3_ = int(param1[0]);
            this.m_txtRank.text = param1[0];
            _loc4_ = _loc3_;
            if(_loc3_ == 7 || _loc3_ == 8)
            {
               _loc3_ = 7;
            }
            else if(_loc3_ == 9 || _loc3_ == 10)
            {
               _loc3_ = 8;
            }
            else if(_loc3_ > 10 && _loc3_ < 40)
            {
               _loc3_ = 9;
            }
            _loc2_ = CampRankControl.getInstance().getPassRankRewardCfg(_loc3_);
            param1 = StringUtil.extractStringToNumberInArray(_loc2_["RewardList"]);
            m_pd = GameData.g_propList.getProp(param1[0][0]);
            m_pd.curHeapNum = param1[0][1];
            this.m_grid.addOrUpdateIcon(m_pd);
            this.m_content.visible = true;
         }
         else
         {
            this.m_content.visible = false;
         }
      }
   }
}

