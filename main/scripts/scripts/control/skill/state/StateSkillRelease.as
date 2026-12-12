package control.skill.state
{
   import animation.BaseTween;
   import animation.ITween;
   import animation.ITweenAnimation;
   import control.MessageControl;
   import control.events.DataRoleEvent;
   import control.events.SkillEvent;
   import control.map.MapGridControl;
   import control.player.RoleBulletControl;
   import control.player.me.SkillMeActControl;
   import data.GameData;
   import data.IroleData;
   import data.skill.SkillData;
   import data.skill.SkillReleaseData;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.geom.Point;
   import utils.BattleUtils;
   
   public class StateSkillRelease extends EventDispatcher implements IStateSkill
   {
      
      private var m_releaseData:SkillReleaseData;
      
      private var currentMoveIndex:int = 0;
      
      private var currentMoveWaitTime:int;
      
      private var currentMoveTime:int;
      
      private var currentMoveCompleteWaitTime:int;
      
      private var m_skillData:SkillData;
      
      private var m_roleData:IroleData;
      
      private var m_complete:Boolean;
      
      private var m_actTweens:Array;
      
      private var m_hitTestDelay:int;
      
      private var m_isHitTested:Boolean;
      
      private var m_sendCD:int = 100;
      
      private var m_newPos:Point;
      
      private var m_changeDir:Boolean;
      
      public function StateSkillRelease(param1:SkillData, param2:IroleData)
      {
         super();
         m_releaseData = new SkillReleaseData();
         m_actTweens = [];
         m_skillData = param1;
         m_newPos = m_skillData.newPos;
         m_roleData = param2;
         m_hitTestDelay = param1.hitDelay;
      }
      
      private static function getPropertyNameByIndex(param1:int) : String
      {
         var _loc2_:String = null;
         switch(param1)
         {
            case 0:
               _loc2_ = "x";
               break;
            case 1:
               _loc2_ = "y";
               break;
            case 2:
               _loc2_ = "h";
         }
         return _loc2_;
      }
      
      public function start() : void
      {
         var _loc1_:Array = null;
         if(m_roleData && m_roleData.id == GameData.g_id)
         {
            GameData.me.skillReleaseX = m_roleData.x;
            GameData.me.skillReleaseY = m_roleData.y;
            if(m_skillData.type == 8 || m_skillData.type == 15 || m_skillData.type == 17 && m_newPos)
            {
               GameData.me.skillReleaseX = m_newPos.x;
               GameData.me.skillReleaseY = m_newPos.y;
            }
            _loc1_ = [7,11];
            if(m_skillData.frontKeyCode && _loc1_.indexOf(m_skillData.frontKeyCode[0]) >= 0 && m_newPos)
            {
               GameData.me.skillReleaseX = m_newPos.x;
               GameData.me.skillReleaseY = m_newPos.y;
            }
         }
         MessageControl.getInstance().sendSkillCMD(m_roleData,m_skillData);
         m_sendCD = 100;
         m_roleData.addEventListener(DataRoleEvent.CHANGE_ACTION,onActIdChange);
         checkComplete();
      }
      
      public function get complete() : Boolean
      {
         return m_complete;
      }
      
      public function refresh(param1:int) : void
      {
         checkHitTest(param1);
         currentMoveWaitTime -= param1;
         if(currentMoveWaitTime > 0)
         {
            return;
         }
         refreshTweens(param1);
      }
      
      private function checkHitTest(param1:int) : void
      {
         m_hitTestDelay -= param1;
         if(m_hitTestDelay < 0 && !m_isHitTested)
         {
            dispatchEvent(new SkillEvent("startHistest"));
            m_isHitTested = true;
         }
      }
      
      private function checkComplete() : void
      {
         if(currentMoveIndex >= m_skillData.attackMoveTimes.length || !m_skillData.isShowAct)
         {
            if(!this.m_hitTestDelay && this.m_skillData && this.m_skillData.castByServer)
            {
               dispatchEvent(new SkillEvent("startHistest"));
               m_isHitTested = true;
            }
            m_complete = true;
            dispatchEvent(new Event("complete"));
         }
         else
         {
            switchIndex(currentMoveIndex);
         }
         currentMoveIndex = currentMoveIndex + 1;
      }
      
      private function refreshTweens(param1:int) : void
      {
         var _loc2_:ITween = null;
         for each(_loc2_ in m_actTweens)
         {
            if(this.m_skillData.buffStopMove && this.m_skillData.buffStopMove.length > 0)
            {
               if(m_roleData)
               {
                  if(SkillMeActControl.getInstance().checkBuffByType(this.m_skillData.buffStopMove,m_roleData))
                  {
                     (_loc2_ as ITweenAnimation).forceProperty = true;
                  }
               }
            }
            _loc2_.refresh(param1);
         }
         if(!m_roleData || m_roleData.id != GameData.g_id)
         {
            return;
         }
         m_sendCD += param1;
      }
      
      private function isAllTweensComplete() : Boolean
      {
         var _loc1_:ITween = null;
         for each(_loc1_ in m_actTweens)
         {
            if(!_loc1_.complete)
            {
               return false;
            }
         }
         return true;
      }
      
      private function switchIndex(param1:int) : void
      {
         var _loc2_:Array = m_skillData.attackMoveTimes[param1];
         currentMoveWaitTime = _loc2_[0];
         currentMoveTime = _loc2_[1];
         m_actTweens.length = 0;
         startDuring(0,param1,currentMoveTime);
         if(this.m_skillData.isShowAct)
         {
            m_roleData.actID = m_skillData.attackActions[param1];
            if(m_roleData.id == GameData.me.id)
            {
               BattleUtils.createData(m_skillData.id,2,m_skillData.consumeMP);
            }
         }
      }
      
      private function onActIdChange(param1:Event) : void
      {
         if(m_roleData == null || m_skillData == null || m_skillData.attackActions == null)
         {
            param1.target.removeEventListener(DataRoleEvent.CHANGE_ACTION,onActIdChange);
            return;
         }
         if(m_skillData.attackActions.indexOf(m_roleData.actID) < 0)
         {
            checkComplete();
         }
      }
      
      public function destroy() : void
      {
         var _loc1_:ITween = null;
         if(m_actTweens == null)
         {
            return;
         }
         for each(_loc1_ in m_actTweens)
         {
            _loc1_.destroy();
         }
         m_actTweens.length = 0;
         m_releaseData = null;
         m_actTweens = null;
         m_skillData = null;
         m_roleData.removeEventListener(DataRoleEvent.CHANGE_ACTION,onActIdChange);
         m_roleData = null;
      }
      
      private function startDuring(param1:int, param2:int, param3:int) : void
      {
         var _loc8_:int = 0;
         var _loc11_:ITweenAnimation = null;
         var _loc10_:String = null;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         if(m_skillData.isMoveTween)
         {
            _loc12_ = Math.abs(m_roleData.x - RoleBulletControl.getInstance().cacheInitPositionX);
            _loc13_ = RoleBulletControl.getInstance().cacheInitPositionY - m_roleData.y;
            if(m_roleData.id != GameData.me.id)
            {
               _loc12_ = Math.abs(m_roleData.x - m_skillData.newPos.x);
               _loc13_ = m_skillData.newPos.y - m_roleData.y;
            }
            m_skillData.attackMoveLens[param2] = [_loc12_,_loc13_,0];
         }
         var _loc4_:Array = m_skillData.attackMoveLens[param2];
         var _loc5_:Array = m_skillData.attackMoveTypes[param2];
         var _loc9_:Array = caculateTweenToValues(param2);
         if(this.m_skillData.type == 8 || this.m_skillData.type == 15)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc4_.length)
            {
               if(_loc4_[_loc6_] == 0 && _loc6_ < 2)
               {
                  _loc4_[_loc6_] = 1;
               }
               _loc6_++;
            }
         }
         if(this.m_skillData.type == 17)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc4_.length)
            {
               if(_loc4_[_loc6_] == 0 && _loc6_ < 3)
               {
                  _loc4_[_loc6_] = 1;
               }
               _loc6_++;
            }
         }
         _loc6_ = 0;
         if(_loc4_.length > 3 && _loc4_[3] == 1)
         {
            m_changeDir = true;
            if(m_roleData.panelDir == -1)
            {
               m_roleData.dir = 10;
            }
            else if(m_roleData.panelDir == 1)
            {
               m_roleData.dir = 8;
            }
            m_roleData.panelDir = -m_roleData.panelDir;
            MessageControl.getInstance().sendMeMoveCMD(0);
         }
         while(_loc6_ < _loc4_.length)
         {
            if(_loc4_[_loc6_] != 0 && _loc6_ < 3)
            {
               _loc11_ = new BaseTween();
               if(_loc6_ < 3)
               {
                  _loc10_ = getPropertyNameByIndex(_loc6_);
               }
               _loc8_ = int(_loc9_[_loc6_]);
               _loc7_ = 0;
               if(param3 == 1000)
               {
                  _loc7_ = 1;
               }
               _loc11_.start(m_roleData,_loc10_,m_roleData[_loc10_],_loc8_,param3,_loc7_);
               _loc11_.tweenType = _loc5_[_loc6_];
               m_actTweens.push(_loc11_);
               if(m_roleData.id == GameData.g_id)
               {
                  if(m_changeDir)
                  {
                     _loc11_.addEventListener("complete",onOneTweenCompleteDir);
                     m_changeDir = false;
                  }
                  else
                  {
                     _loc11_.addEventListener("complete",onOneTweenComplete);
                  }
               }
               _loc11_.refresh(param1);
            }
            _loc6_++;
         }
      }
      
      private function onOneTweenCompleteDir(param1:Event) : void
      {
         if(m_roleData.id == GameData.g_id)
         {
            if(m_sendCD >= 100)
            {
               m_sendCD = 0;
               if(m_roleData.panelDir == -1)
               {
                  m_roleData.dir = 10;
               }
               else if(m_roleData.panelDir == 1)
               {
                  m_roleData.dir = 8;
               }
               m_roleData.panelDir = -m_roleData.panelDir;
            }
            MessageControl.getInstance().sendMeMoveCMD(0);
            trace("Tween结束，发送玩家移动数据");
         }
      }
      
      private function onOneTweenComplete(param1:Event) : void
      {
         var _loc2_:Array = null;
         if(m_roleData.id == GameData.g_id)
         {
            if(m_sendCD >= 100)
            {
               m_sendCD = 0;
               _loc2_ = m_skillData.attackMoveLens[0];
               if(_loc2_ && _loc2_.length > 3 && _loc2_[3] == 2)
               {
                  if(GameData.me.panelDir == -1)
                  {
                     GameData.me.dir = 10;
                  }
                  else if(GameData.me.panelDir == 1)
                  {
                     GameData.me.dir = 8;
                  }
                  GameData.me.panelDir = -GameData.me.panelDir;
                  this.m_roleData.actID = 31;
                  MessageControl.getInstance().sendMeMoveCMD();
               }
               else
               {
                  if(this.m_skillData && this.m_skillData.id == 9200011)
                  {
                     this.m_roleData.actID = 31;
                  }
                  MessageControl.getInstance().sendMeMoveCMD(0);
               }
               trace("Tween结束，发送玩家移动数据");
            }
         }
         if(this.m_skillData && this.m_skillData.boxid == 9)
         {
            checkComplete();
         }
      }
      
      private function caculateTweenToValues(param1:int) : Array
      {
         var _loc2_:Array = [];
         var _loc3_:Array = m_skillData.attackMoveLens[param1];
         if(m_roleData.panelDir == 0)
         {
            m_roleData.panelDir = 1;
         }
         var _loc5_:int = m_roleData.x + _loc3_[0] * m_roleData.panelDir;
         var _loc7_:int = m_roleData.y + _loc3_[1];
         var _loc6_:int = m_roleData.h + _loc3_[2] * -1;
         if(m_skillData.type == 8 || m_skillData.type == 15 || m_skillData.type == 17)
         {
            if(m_newPos)
            {
               _loc5_ = this.m_newPos.x;
               _loc7_ = this.m_newPos.y;
            }
         }
         var _loc4_:Array = [7,11,12];
         if(m_skillData.frontKeyCode && _loc4_.indexOf(m_skillData.frontKeyCode[m_skillData.frontKeyCode.length - 1]) >= 0 && param1 == 0)
         {
            if(m_newPos)
            {
               _loc5_ = this.m_newPos.x;
               _loc7_ = this.m_newPos.y;
            }
         }
         if(_loc6_ >= 0)
         {
            _loc6_ = 0;
         }
         if(m_skillData.type == 17)
         {
            _loc6_ = 0;
         }
         if(m_roleData.isReal)
         {
            _loc5_ = MapGridControl.getInstance().mapBoardCheckX(m_roleData.x,m_roleData.y,_loc5_,_loc7_);
            _loc7_ = MapGridControl.getInstance().mapBoardCheckY(_loc5_,m_roleData.y,_loc5_,_loc7_);
         }
         _loc2_.push(_loc5_);
         _loc2_.push(_loc7_);
         _loc2_.push(_loc6_);
         return _loc2_;
      }
   }
}

