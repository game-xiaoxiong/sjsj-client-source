package ui.room.Speed
{
   import cfg.constCFG;
   import control.room.RoomControl;
   import flash.display.MovieClip;
   import net.protocol.speedCompete.Send;
   
   public class SpeedRankControl
   {
      
      public static const TYPE_RANK:int = 0;
      
      public static const TYPE_HISTORY:int = 1;
      
      private static var m_instance:SpeedRankControl;
      
      private var m_speedRankPanel:SpeedRankPanel;
      
      private var m_firstRank:SpeedRankTeamItem;
      
      private var m_showType:int = 0;
      
      public function SpeedRankControl()
      {
         super();
      }
      
      public static function getInstance() : SpeedRankControl
      {
         if(m_instance == null)
         {
            m_instance = new SpeedRankControl();
         }
         return m_instance;
      }
      
      public function showHistory() : void
      {
         this.openSpeedRankPanel(1);
      }
      
      public function openSpeedRankPanel(param1:int = 0) : void
      {
         if(param1 != 0 && param1 != 1)
         {
            return;
         }
         this.m_showType = param1;
         if(m_showType == 0)
         {
            Send.requestSpeedCompeteList();
         }
         else if(SpeedRankDataControl.getInstance().preFirstData == null)
         {
            Send.requestSpeedCompeteList();
         }
         if(m_speedRankPanel == null)
         {
            m_speedRankPanel = new SpeedRankPanel();
         }
         if(!m_speedRankPanel.isPopUp)
         {
            m_speedRankPanel.show();
            m_speedRankPanel.move(100,0);
         }
         m_speedRankPanel.refresh();
      }
      
      public function get showType() : int
      {
         return this.m_showType;
      }
      
      public function closeSpeedRankPanel() : void
      {
         if(m_speedRankPanel != null && Boolean(m_speedRankPanel.isPopUp))
         {
            m_speedRankPanel.hide();
         }
      }
      
      public function refresh() : void
      {
         if(m_speedRankPanel != null && Boolean(m_speedRankPanel.isPopUp))
         {
            m_speedRankPanel.refresh();
         }
         updateFirstRank();
      }
      
      public function pushFirstRank(param1:MovieClip) : void
      {
         m_firstRank = new SpeedRankTeamItem(param1,1);
         updateFirstRank();
      }
      
      private function updateFirstRank() : void
      {
         var _loc1_:int = 0;
         if(m_firstRank)
         {
            _loc1_ = RoomControl.getInstance().stateData.roomType;
            if(constCFG.SPEED_COMPETE_ROOM_TYPE.indexOf(_loc1_) > 0)
            {
               m_firstRank.setData(1,SpeedRankDataControl.getInstance().getTopsSpeedDataByIndex(0,_loc1_));
            }
            else
            {
               m_firstRank.setData(1,SpeedRankDataControl.getInstance().getDataByIndex(0));
            }
         }
      }
   }
}

