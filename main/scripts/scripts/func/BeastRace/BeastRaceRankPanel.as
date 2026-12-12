package func.BeastRace
{
   import cfg.Global;
   import data.GameData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.PKRace.PKRaceControl;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.button.F_tabBar;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   import wx.events.ItemClickEvent;
   
   public class BeastRaceRankPanel extends CommonSubUI
   {
      
      private var m_subBar:F_tabBar;
      
      private var m_scoreVec:Vector.<BeastRaceRankGrid>;
      
      private var m_btnPre:SimpleButton;
      
      private var m_btnNext:SimpleButton;
      
      private var m_txtPageNum:F_label;
      
      private var m_txtMyRank:F_label;
      
      private var m_page:int = 12;
      
      private var m_maxPage:int = 1;
      
      private var m_curPage:int = 1;
      
      private var m_select:int = 1;
      
      private var m_name1:F_label;
      
      private var m_name2:F_label;
      
      private var m_name3:F_label;
      
      private var m_mcTitle1:MovieClip;
      
      private var m_mcTitle2:MovieClip;
      
      private var m_mcTitle3:MovieClip;
      
      private var m_btnClose:SimpleButton;
      
      public function BeastRaceRankPanel(param1:DisplayObjectContainer, param2:UIComponent)
      {
         param1 = Global.g_ResourcesManager.getResForDisObj("SJ_BeastRace_RankPanel") as MovieClip;
         super(param1,param2,0);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_btnClose = m_content["fla_btnClose"] as SimpleButton;
         m_btnClose.addEventListener("click",onBtnCloseClicked);
         initUI();
         resetAfterLoad();
      }
      
      private function onBtnCloseClicked(param1:MouseEvent) : void
      {
         this.visible = false;
      }
      
      private function initUI() : void
      {
         var _loc1_:BeastRaceRankGrid = null;
         var _loc2_:int = 0;
         m_name1 = new F_label(m_content["fla_titleName1"] as TextField);
         m_name2 = new F_label(m_content["fla_titleName2"] as TextField);
         m_name3 = new F_label(m_content["fla_titleName3"] as TextField);
         m_scoreVec = new Vector.<BeastRaceRankGrid>();
         _loc2_ = 1;
         while(_loc2_ <= m_page)
         {
            _loc1_ = new BeastRaceRankGrid(m_content["fla_mcRank" + _loc2_],1);
            m_scoreVec.push(_loc1_);
            _loc2_++;
         }
         m_mcTitle1 = Global.g_ResourcesManager.getResForDisObj("Fla_Interface1_PassTitle_1005") as MovieClip;
         m_mcTitle2 = Global.g_ResourcesManager.getResForDisObj("Fla_Interface1_PassTitle_1006") as MovieClip;
         m_mcTitle3 = Global.g_ResourcesManager.getResForDisObj("Fla_Interface1_PassTitle_1007") as MovieClip;
         m_mcTitle1.x = m_name1.x;
         m_mcTitle1.y = m_name1.y;
         m_mcTitle2.x = m_name2.x;
         m_mcTitle2.y = m_name2.y;
         m_mcTitle3.x = m_name3.x;
         m_mcTitle3.y = m_name3.y;
         m_content.addChild(m_mcTitle1);
         m_content.addChild(m_mcTitle2);
         m_content.addChild(m_mcTitle3);
      }
      
      public function set selectIndex(param1:int) : void
      {
         m_subBar.selectIndex = param1;
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         m_select = param1.index;
         trace("+++++++++++++++++++++");
         refresh();
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage = m_curPage - 1;
            refreshPage();
         }
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage = m_curPage + 1;
            refreshPage();
         }
      }
      
      private function refreshPage() : void
      {
         refreshData();
      }
      
      public function refresh() : void
      {
         refreshPage();
      }
      
      private function getMyRank() : String
      {
         var _loc2_:int = 0;
         var _loc3_:String = "未上榜";
         var _loc1_:Array = PKRaceControl.getInstance().finalRankList;
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            if(_loc1_[_loc2_][0] == GameData.me.id)
            {
               _loc3_ = (_loc2_ + 1).toString();
               break;
            }
            _loc2_++;
         }
         return _loc3_;
      }
      
      public function refreshData() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = BeastRaceControl.getInstance().rankList;
         _loc2_ = 0;
         while(_loc2_ < m_page)
         {
            m_scoreVec[_loc2_].setData(_loc1_[_loc2_],_loc2_ + 1);
            _loc2_++;
         }
      }
   }
}

