package func.PKRace.rank
{
   import flash.events.MouseEvent;
   import net.protocol.pkWheel.Send;
   import ui.commonComponent.CommonWindow;
   
   public class PKRaceRankPanel extends CommonWindow
   {
      
      private var m_type:int;
      
      private var m_32Rank:PKRace32RankPanel;
      
      private var m_scoreRank:PKRaceScoreRankPanel;
      
      private var m_sendFinal:Boolean;
      
      public function PKRaceRankPanel(param1:int)
      {
         super();
         hasMask = true;
         m_type = param1;
      }
      
      public function set rankType(param1:*) : void
      {
         m_type = param1;
      }
      
      private function initListener() : void
      {
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function abs_initChildrenName() : void
      {
         m_mainView.x += 125;
         m_mainView.y += 10;
         super.abs_initChildrenName();
         m_32Rank = new PKRace32RankPanel(m_mainView["fla_mc32Rank"]);
         m_32Rank.visible = false;
         m_scoreRank = new PKRaceScoreRankPanel(m_mainView["fla_mcScoreRank"]);
         m_scoreRank.visible = false;
         initListener();
         addElement(m_mainView);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         if(initialized)
         {
            return;
         }
         m_layer = 7;
         isExclusive = false;
         resourceName = "PKRace_Rank";
         mainViewClass = "SJ_PKRace_Rank";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         updateData();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         updateData();
      }
      
      override protected function closeBtn_clickHandler(param1:MouseEvent) : void
      {
         this.windowClose();
      }
      
      public function updateData() : void
      {
         m_32Rank.visible = m_type == 1;
         m_scoreRank.visible = m_type == 2;
         if(m_type == 2)
         {
            Send.sendGetWheelRankInfo(2);
         }
         else
         {
            if(!m_sendFinal)
            {
               Send.sendPKWheelFinalRankInfo();
               m_sendFinal = true;
            }
            m_32Rank.refresh();
         }
      }
      
      public function updateRankData() : void
      {
         if(m_type == 2)
         {
            m_scoreRank.refresh();
         }
         else
         {
            m_32Rank.refresh();
         }
      }
   }
}

