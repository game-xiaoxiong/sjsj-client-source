package ui.newTower.data
{
   import control.data.DataBackpackControl;
   import data.GameData;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   
   public class NewTowerData extends EventDispatcher
   {
      
      public static const totalClueNum:int = 78;
      
      private var m_lastFloor:int = -1;
      
      private var m_enterPassFloor:int = 1;
      
      private var m_playingFloor:int = -1;
      
      private var m_keyNum:int = -1;
      
      private var m_historyMax:int = 0;
      
      private var m_isGetSoul:int = 0;
      
      private var m_restartTime:int = 0;
      
      private var m_curMaxFloor:int = -1;
      
      private var m_yestMaxFloor:int = -1;
      
      private var m_yestRewardEnable:Boolean = false;
      
      private var m_clueNum:int = -1;
      
      private var m_justLayer:int;
      
      private var m_justTotalTime:int;
      
      private var m_bigFloor:int;
      
      public function NewTowerData()
      {
         super();
      }
      
      public function get isGetSoul() : int
      {
         var _loc1_:Boolean = false;
         _loc1_ = DataBackpackControl.getInstance().getCountBySubType(10049) > 0;
         return _loc1_ ? 1 : 0;
      }
      
      public function set isGetSoul(param1:int) : void
      {
         m_isGetSoul = param1;
      }
      
      public function get historyMax() : int
      {
         return m_historyMax;
      }
      
      public function set historyMax(param1:int) : void
      {
         m_historyMax = param1;
      }
      
      public function get restartTime() : int
      {
         return m_restartTime;
      }
      
      public function set restartTime(param1:int) : void
      {
         m_restartTime = param1;
      }
      
      public function get bigFloor() : int
      {
         return m_bigFloor;
      }
      
      public function set bigFloor(param1:int) : void
      {
         m_bigFloor = param1;
      }
      
      public function get justTotalTime() : int
      {
         return m_justTotalTime;
      }
      
      public function checkClueEnough() : Boolean
      {
         return clueNum >= 78;
      }
      
      public function set justTotalTime(param1:int) : void
      {
         m_justTotalTime = param1;
      }
      
      public function get justLayer() : int
      {
         return m_justLayer;
      }
      
      public function set justLayer(param1:int) : void
      {
         m_justLayer = param1;
      }
      
      public function get enterPassFloor() : int
      {
         return m_enterPassFloor;
      }
      
      public function set enterPassFloor(param1:int) : void
      {
         m_enterPassFloor = param1;
      }
      
      public function get playingFloor() : int
      {
         return m_playingFloor;
      }
      
      public function set playingFloor(param1:int) : void
      {
         m_playingFloor = param1;
      }
      
      public function get clueNum() : int
      {
         if(m_clueNum != -1)
         {
            return m_clueNum;
         }
         return int(GameData.g_goodsList.getCountByItemId(30097));
      }
      
      public function set clueNum(param1:int) : void
      {
         m_clueNum = param1;
      }
      
      public function get yestRewardEnable() : Boolean
      {
         return m_yestRewardEnable;
      }
      
      public function set yestRewardEnable(param1:Boolean) : void
      {
         m_yestRewardEnable = param1;
      }
      
      public function get yestMaxFloor() : int
      {
         return m_yestMaxFloor;
      }
      
      public function set yestMaxFloor(param1:int) : void
      {
         m_yestMaxFloor = param1;
      }
      
      public function get curMaxFloor() : int
      {
         return m_curMaxFloor;
      }
      
      public function set curMaxFloor(param1:int) : void
      {
         m_curMaxFloor = param1;
      }
      
      [Bindable("lastLayerChange")]
      public function get lastFloor() : int
      {
         return m_lastFloor;
      }
      
      public function set lastFloor(param1:int) : void
      {
         if(m_lastFloor !== param1)
         {
            m_lastFloor = param1;
            dispatchEvent(new Event("lastLayerChange"));
         }
      }
      
      [Bindable("keyNumChange")]
      public function get keyNum() : int
      {
         var _loc1_:int = 0;
         if(GameData.me.vipStatus == 1 || GameData.me.vipStatus == 3)
         {
            _loc1_ = 3 - m_keyNum;
         }
         else
         {
            _loc1_ = 3 - m_keyNum;
         }
         return _loc1_ > 0 ? _loc1_ : 0;
      }
      
      public function set keyNum(param1:int) : void
      {
         if(m_keyNum !== param1)
         {
            m_keyNum = param1;
            dispatchEvent(new Event("keyNumChange"));
         }
      }
   }
}

