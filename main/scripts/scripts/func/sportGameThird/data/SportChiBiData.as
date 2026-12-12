package func.sportGameThird.data
{
   import cfg.Global;
   import control.DelayManage;
   import data.passData.PassData;
   import event.GameEvent;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import func.changesoul.ChangeSoulControl;
   import utils.baseAnimation.AnimationFactory;
   
   public class SportChiBiData
   {
      
      private var m_gameStatus:int;
      
      private var m_fightSoulList:Array;
      
      private var m_passDic:Dictionary;
      
      private var m_curSoulIndex:int;
      
      private var m_curSoulHP:int;
      
      private var m_selectArr:Array;
      
      private var m_curCfgDataPoint:SportGameChibiConfigDataItem;
      
      public function SportChiBiData()
      {
         super();
      }
      
      public function allDead() : void
      {
         var requestLeaveRoom:* = function():void
         {
            Global.g_NetEvents.dispatchEvent(new GameEvent("gameLeaveInstance"));
         };
         AnimationFactory.getMcAnimation("InstanceView_SportGameChibi",new Point(80,360),Global.g_SceneManager.getLayer(7)).start();
         DelayManage.getInstance().doDelay(3000,requestLeaveRoom);
      }
      
      public function oneDead() : void
      {
         m_curSoulIndex = m_curSoulIndex + 1;
         ChangeSoulControl.getInstance().resetSoul();
      }
      
      public function get curCfgPoint() : SportGameChibiConfigDataItem
      {
         var _loc1_:int = 0;
         var _loc2_:SportGameChibiConfigDataItem = null;
         _loc1_ = 0;
         while(_loc1_ < SportGameChibiConfigData.getInstance().getDicLength())
         {
            _loc2_ = SportGameChibiConfigData.getInstance().getItemByIndex(_loc1_ + 1);
            if(m_passDic[_loc2_.passId] == 0 || m_passDic[_loc2_.passId] == null)
            {
               return _loc2_;
            }
            _loc1_++;
         }
         return null;
      }
      
      public function get selectArr() : Array
      {
         if(m_selectArr == null)
         {
            m_selectArr = [];
         }
         return m_selectArr;
      }
      
      public function set selectArr(param1:Array) : void
      {
         m_selectArr = param1;
      }
      
      public function get passDic() : Dictionary
      {
         return m_passDic;
      }
      
      public function set passDic(param1:Dictionary) : void
      {
         m_passDic = param1;
      }
      
      public function get curSoulHP() : int
      {
         return m_curSoulHP;
      }
      
      public function set curSoulHP(param1:int) : void
      {
         m_curSoulHP = param1;
      }
      
      public function get curSoulIndex() : int
      {
         return m_curSoulIndex;
      }
      
      public function set curSoulIndex(param1:int) : void
      {
         m_curSoulIndex = param1;
      }
      
      public function get fightSoulList() : Array
      {
         return m_fightSoulList;
      }
      
      public function set fightSoulList(param1:Array) : void
      {
         m_fightSoulList = param1;
      }
      
      public function get gameStatus() : int
      {
         if(m_curSoulIndex == 0)
         {
            return 1;
         }
         if(m_curSoulIndex > m_fightSoulList.length)
         {
            return 2;
         }
         if(curCfgPoint == null)
         {
            return 3;
         }
         return 0;
      }
      
      public function checkIsChiBi(param1:PassData) : Boolean
      {
         if(param1 && param1.passType == 17)
         {
            return true;
         }
         return false;
      }
   }
}

