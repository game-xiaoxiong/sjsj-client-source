package func.PKRace
{
   import cfg.Global;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.PKRace.rank.PKRaceRewardGrid;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class PKRaceRewardPanel extends CommonSubUI
   {
      
      private var m_data:Array = [];
      
      private var m_btnClose:SimpleButton;
      
      private var m_cfgList:Array;
      
      private var m_scoreVec:Vector.<PKRaceNormalRewardGrid>;
      
      public function PKRaceRewardPanel(param1:DisplayObjectContainer, param2:UIComponent)
      {
         param1 = Global.g_ResourcesManager.getResForDisObj("SJ_PKRace_NormalReward") as MovieClip;
         super(param1,param2,0);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:PKRaceNormalRewardGrid = null;
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         m_btnClose = m_content["fla_btnClose"];
         m_btnClose.addEventListener("click",onBtnCloseClicked);
         m_data.push([7001,"首次胜利"]);
         m_data.push([7002,"获得第3场胜利 "]);
         m_data.push([7003,"完成10场战斗"]);
         m_data.push([7004,"同一局战斗中连续击败2个武魂"]);
         m_data.push([7005,"累积击败8个不同的武魂"]);
         m_scoreVec = new Vector.<PKRaceNormalRewardGrid>();
         _loc2_ = 1;
         while(_loc2_ <= 5)
         {
            _loc1_ = new PKRaceNormalRewardGrid(m_content["fla_mcRace"]["fla_mcReward" + _loc2_]);
            m_scoreVec.push(_loc1_);
            _loc1_.setData(m_data[_loc2_ - 1][0],m_data[_loc2_ - 1][1]);
            _loc2_++;
         }
         resetAfterLoad();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_resourceName = "PKRace_RES";
         m_className = "SJ_PKRace_NormalReward";
      }
      
      private function onBtnCloseClicked(param1:MouseEvent) : void
      {
         this.visible = false;
      }
      
      public function refresh() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_scoreVec.length)
         {
            m_scoreVec[_loc1_].refreshStatus();
            _loc1_++;
         }
      }
      
      private function refreshData(param1:Array, param2:Vector.<PKRaceRewardGrid>) : void
      {
      }
   }
}

