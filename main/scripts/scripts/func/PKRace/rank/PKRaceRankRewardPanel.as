package func.PKRace.rank
{
   import cfg.Global;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class PKRaceRankRewardPanel extends CommonSubUI
   {
      
      private var m_btnClose:SimpleButton;
      
      private var m_cfgList:Array;
      
      private var m_scoreVec:Vector.<PKRaceRewardGrid>;
      
      private var m_groupVec:Vector.<PKRaceRewardGrid>;
      
      private var m_raceVec:Vector.<PKRaceRewardGrid>;
      
      public function PKRaceRankRewardPanel(param1:DisplayObjectContainer, param2:UIComponent)
      {
         param1 = Global.g_ResourcesManager.getResForDisObj("SJ_PKRace_RankReward") as MovieClip;
         super(param1,param2,0);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:PKRaceRewardGrid = null;
         var _loc4_:int = 0;
         var _loc3_:PKRaceRewardGrid = null;
         _loc4_ = 0;
         var _loc1_:PKRaceRewardGrid = null;
         _loc4_ = 0;
         super.abs_initChildrenName();
         m_btnClose = m_content["fla_btnClose"];
         m_btnClose.addEventListener("click",onBtnCloseClicked);
         m_scoreVec = new Vector.<PKRaceRewardGrid>();
         _loc4_ = 1;
         while(_loc4_ <= 3)
         {
            _loc2_ = new PKRaceRewardGrid(m_content["fla_mcScore"]["fla_mcReward" + _loc4_]);
            m_scoreVec.push(_loc2_);
            _loc4_++;
         }
         m_groupVec = new Vector.<PKRaceRewardGrid>();
         _loc4_ = 1;
         while(_loc4_ <= 3)
         {
            _loc3_ = new PKRaceRewardGrid(m_content["fla_mcGroup"]["fla_mcReward" + _loc4_]);
            m_groupVec.push(_loc3_);
            _loc4_++;
         }
         m_raceVec = new Vector.<PKRaceRewardGrid>();
         _loc4_ = 1;
         while(_loc4_ <= 6)
         {
            _loc1_ = new PKRaceRewardGrid(m_content["fla_mcRace"]["fla_mcReward" + _loc4_]);
            m_raceVec.push(_loc1_);
            _loc4_++;
         }
         resetAfterLoad();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_resourceName = "PKRace_RES";
         m_className = "SJ_PKRace_RankReward";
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
         refreshData(m_cfgList[2],m_scoreVec);
         refreshData(m_cfgList[3],m_groupVec);
         refreshData(m_cfgList[4],m_raceVec);
      }
      
      private function refreshData(param1:Array, param2:Vector.<PKRaceRewardGrid>) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = int(param1.length);
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            param2[_loc3_].setData(param1[_loc4_ - _loc3_ - 1]);
            _loc3_++;
         }
      }
      
      private function initCFG() : void
      {
         var _loc1_:XML = null;
         var _loc2_:XML = Global.g_ResourcesManager.getResXML("prop3V3Exch");
         m_cfgList = [];
         m_cfgList[2] = [];
         m_cfgList[3] = [];
         m_cfgList[4] = [];
         for each(_loc1_ in _loc2_..item)
         {
            switch(int(_loc1_.@Stage) - 2)
            {
               case 0:
                  m_cfgList[2].push(_loc1_);
                  break;
               case 1:
                  m_cfgList[3].push(_loc1_);
                  break;
               case 2:
                  m_cfgList[4].push(_loc1_);
            }
         }
      }
   }
}

