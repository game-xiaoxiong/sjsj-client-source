package func.BeastRace
{
   import cfg.Global;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class BeastRaceRewardPanel extends CommonSubUI
   {
      
      private static var REWARD_TIPS:Array = ["每局战斗结束后，满足条件的奖励会自动发放，奖励隔天重置","对局结束后，当满足条件时，奖励会自动发放；奖励每个小赛季重置","对局结束后，当满足条件时，奖励会自动发放；奖励每个大赛季重置"];
      
      private var m_btnClose:SimpleButton;
      
      private var m_cfgList:Array;
      
      private var m_scoreVec:Vector.<BeastRaceNormalRewardGrid>;
      
      private var m_vecRankBtn:Vector.<F_button>;
      
      private var m_index:int = 0;
      
      private var m_txtDesc:F_label;
      
      public function BeastRaceRewardPanel(param1:DisplayObjectContainer, param2:UIComponent)
      {
         param1 = Global.g_ResourcesManager.getResForDisObj("SJ_BeastRace_NormalReward") as MovieClip;
         super(param1,param2,0);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:BeastRaceNormalRewardGrid = null;
         var _loc3_:int = 0;
         var _loc1_:F_button = null;
         _loc3_ = 0;
         super.abs_initChildrenName();
         m_btnClose = m_content["fla_btnClose"];
         m_btnClose.addEventListener("click",onBtnCloseClicked);
         m_txtDesc = new F_label(m_content["fla_txtDesc"] as TextField);
         m_scoreVec = new Vector.<BeastRaceNormalRewardGrid>();
         _loc3_ = 1;
         while(_loc3_ <= 4)
         {
            _loc2_ = new BeastRaceNormalRewardGrid(m_content["fla_mcRace"]["fla_mcReward" + _loc3_]);
            m_scoreVec.push(_loc2_);
            _loc3_++;
         }
         m_vecRankBtn = new Vector.<F_button>();
         _loc3_ = 1;
         while(_loc3_ < 4)
         {
            _loc1_ = new F_button(m_content["fla_btnReward" + _loc3_]);
            if(_loc3_ == 2)
            {
               _loc1_.visible = false;
            }
            m_vecRankBtn.push(_loc1_);
            m_vecRankBtn[_loc3_ - 1].index = _loc3_;
            m_vecRankBtn[_loc3_ - 1].addEventListener("click",OnBtnRankClicked);
            _loc3_++;
         }
         resetAfterLoad();
      }
      
      private function OnBtnRankClicked(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         switchRank(_loc2_.index);
      }
      
      public function switchRank(param1:int) : void
      {
         if(m_index == param1)
         {
            return;
         }
         for each(var _loc2_:F_button in m_vecRankBtn)
         {
            _loc2_.selected = false;
         }
         m_index = param1;
         m_vecRankBtn[m_index - 1].selected = true;
         this.refreshData();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_resourceName = "BeastRace_RES";
         m_className = "SJ_BeastRace_NormalReward";
      }
      
      private function onBtnCloseClicked(param1:MouseEvent) : void
      {
         this.visible = false;
      }
      
      public function refresh() : void
      {
         if(m_cfgList == null)
         {
            initCFG();
         }
         switchRank(1);
      }
      
      private function refreshData() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = m_cfgList[this.m_index];
         while(_loc2_ < _loc1_.length)
         {
            m_scoreVec[_loc2_].setData(_loc1_[_loc2_]);
            _loc2_++;
         }
         this.m_txtDesc.text = "提示:" + REWARD_TIPS[this.m_index - 1];
      }
      
      private function initCFG() : void
      {
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propBeastChest");
         m_cfgList = [];
         m_cfgList[1] = [];
         m_cfgList[2] = [];
         m_cfgList[3] = [];
         for each(var _loc1_:Object in _loc2_)
         {
            if(!(_loc1_ && !(_loc1_ is String)))
            {
               continue;
            }
            switch(int(_loc1_.Type) - 1)
            {
               case 0:
                  m_cfgList[1].push(_loc1_);
                  break;
               case 1:
                  m_cfgList[2].push(_loc1_);
                  break;
               case 2:
                  m_cfgList[3].push(_loc1_);
            }
         }
      }
   }
}

