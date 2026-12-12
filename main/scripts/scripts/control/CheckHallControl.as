package control
{
   import animation.ITween;
   import cfg.staticCFG;
   import control.room.RoomControl;
   import data.GameData;
   import data.PlayerData;
   import net.protocol.map.Send;
   import utils.DateManage;
   
   public class CheckHallControl implements ITween
   {
      
      private static var m_instance:CheckHallControl;
      
      private var needCheck:Boolean;
      
      private var m_deltaTime:int;
      
      private var m_lastTime:int;
      
      public function CheckHallControl()
      {
         super();
         TweenControl.getInstance().addTween(this);
         if(m_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : CheckHallControl
      {
         if(!m_instance)
         {
            m_instance = new CheckHallControl();
         }
         return m_instance;
      }
      
      public function destroy() : void
      {
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = null;
         if(staticCFG.isCommonArea() || Boolean(staticCFG.isHideScene()))
         {
            return;
         }
         if(checkIsPK() && !KeyControl.keyDown)
         {
            if(GameData.me.modelId != 4 && GameData.me.HP > 0)
            {
               m_deltaTime += param1;
               if(m_deltaTime >= 1000)
               {
                  m_deltaTime = 0;
                  _loc3_ = DateManage.getInstance().getTime().time / 1000;
                  if(_loc3_ - m_lastTime > 30)
                  {
                     m_lastTime = _loc3_;
                     _loc2_ = this.checkHasTeam();
                     if(_loc2_.length > 0)
                     {
                        Send.sendHandCreditDeduct(_loc2_);
                     }
                  }
               }
            }
         }
      }
      
      public function checkIsPK() : Boolean
      {
         if(RoomControl.getInstance().isInRoom)
         {
            if(RoomControl.getInstance().stateData.roomType > 100)
            {
               return true;
            }
         }
         return false;
      }
      
      public function checkHasTeam() : Array
      {
         var _loc2_:Array = GameData.g_playerList.values;
         var _loc1_:Array = [];
         for each(var _loc3_:PlayerData in _loc2_)
         {
            if(_loc3_ && _loc3_.id != GameData.me.id)
            {
               _loc1_.push(_loc3_.id);
            }
         }
         return _loc1_;
      }
      
      public function updateMap() : void
      {
         updateLastTime();
      }
      
      public function updateLastTime() : void
      {
         m_lastTime = DateManage.getInstance().getTime().time / 1000;
      }
   }
}

