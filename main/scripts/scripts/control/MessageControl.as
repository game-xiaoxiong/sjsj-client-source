package control
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.map.MapSwitchControl;
   import control.player.me.SkillMeActControl;
   import control.skill.HitTestCampManage;
   import data.GameData;
   import data.IroleData;
   import data.PlayerData;
   import data.ShootData;
   import data.skill.SkillData;
   import event.GameEvent;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import net.protocol.fight.Send;
   import net.protocol.game.Send;
   import render.sceneEffect.DoubleHitEffect;
   import ui.prompt.PromptControl;
   import utils.BattleUtils;
   import utils.HashMap;
   
   public class MessageControl
   {
      
      private static var g_instance:MessageControl;
      
      private var m_lastMeActId:int = -1;
      
      private var m_lastMeDir:int = -1;
      
      private var m_lastMePanelDir:int = -1;
      
      private var m_lastMeSkillId:int = -1;
      
      private var m_shouldSendMoveCMD:Boolean;
      
      private var m_broadCast:int;
      
      private var m_nowPosition:Point;
      
      private var m_nowTargetId:int;
      
      public function MessageControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单列");
         }
      }
      
      public static function getInstance() : MessageControl
      {
         if(g_instance == null)
         {
            g_instance = new MessageControl();
         }
         return g_instance;
      }
      
      public static function sendHelpSkill(param1:Array) : void
      {
         Global.g_NetEvents.dispatchEvent(new GameEvent("GAME_PLAY_HELP",param1));
      }
      
      public function sendBuffPos(param1:IroleData) : void
      {
         if(param1.id == GameData.g_id)
         {
         }
      }
      
      public function sendSkillCancel(param1:IroleData, param2:SkillData) : void
      {
         if(param1.id == GameData.g_id)
         {
            net.protocol.game.Send.sendPlayerAttackCancel(param2.id);
         }
      }
      
      public function sendSkillPrepare(param1:IroleData, param2:SkillData) : void
      {
         if(param1.id == GameData.g_id)
         {
            net.protocol.fight.Send.sendPlayerAttackPrepare(param2.id);
         }
      }
      
      public function sendDropItemPickup(param1:Array) : void
      {
         net.protocol.game.Send.sendPickupDropItem(param1);
      }
      
      public function sendSkillActSelectPoint(param1:int, param2:Point, param3:int) : void
      {
         net.protocol.fight.Send.sendSkillCastSelectPoint(param1,param2.x,param2.y,param3);
      }
      
      public function onMeDirPanelDirActIdChange(param1:Boolean = false) : void
      {
         var _loc2_:Boolean = false;
         if(m_lastMePanelDir != GameData.me.panelDir)
         {
            _loc2_ = true;
         }
         if(m_lastMeDir != GameData.me.dir)
         {
            _loc2_ = true;
         }
         if(m_lastMeActId != GameData.me.actID)
         {
            _loc2_ = true;
         }
         m_lastMePanelDir = GameData.me.panelDir;
         m_lastMeActId = GameData.me.actID;
         m_lastMeDir = GameData.me.dir;
         if(param1)
         {
            sendMeMoveCMD();
            return;
         }
         if(GameData.me.curSkillID == 0 && _loc2_)
         {
            sendMeMoveCMD();
         }
      }
      
      public function sendSkillCMD(param1:IroleData, param2:SkillData) : void
      {
         var _loc3_:SkillData = null;
         if(param1.id != GameData.g_id)
         {
            return;
         }
         if(param1 && param1.buffContainer)
         {
            if(GameData.me.curSkillID == 0)
            {
               PromptControl.getInstance().debugText("发送技能ID为0的技能");
            }
            param1.buffContainer.onCastSkill(GameData.me.curSkillID);
         }
         var _loc4_:Array = [];
         if(param2.sendCastSkillId > 0)
         {
            PromptControl.getInstance().debugText("施放复制技能：" + param2.sendCastSkillId + "→" + param2.id);
            _loc4_.push(param2.sendCastSkillId);
            param2.sendCastSkillId = 0;
         }
         else
         {
            PromptControl.getInstance().debugText("施放普通技能：" + param2.id);
            _loc4_.push(GameData.me.curSkillID);
         }
         _loc4_.push(GameData.me.panelDir);
         _loc4_.push(GameData.me.x);
         _loc4_.push(GameData.me.y);
         _loc4_.push(GameData.me.h);
         _loc4_.push(GameData.me.skillReleaseX);
         _loc4_.push(GameData.me.skillReleaseY);
         if(param2.hasFollowFlyItem)
         {
            m_nowPosition = new Point(param1.x,param1.y);
            m_nowTargetId = 0;
            _loc4_.push(HitTestCampManage.getOneEnemy(param1.social,2000,checkDistance));
         }
         else if(param2.switchPositionBuffId && param2.switchPositionBuffId.length > 0)
         {
            m_nowPosition = new Point(param1.x,param1.y);
            m_nowTargetId = 0;
            _loc4_.push(getNearEnemyExitBuff(param2.switchPositionBuffId));
         }
         else
         {
            _loc4_.push(0);
         }
         _loc4_.push(param2.id);
         param2.completeTime = 0;
         param2.comboEndShowCD = false;
         if(param2.id == 266001042)
         {
            _loc3_ = GameData.g_skillList.getSkill(int(param2.id / 10));
            if(_loc3_)
            {
               _loc3_.comboEndShowCD = false;
            }
         }
         if(param2.comboPrevSkill.length > 0 && param2.lockTime.length == 0)
         {
            _loc3_ = GameData.g_skillList.getSkill(int(param2.id / 10));
            if(_loc3_)
            {
               _loc3_.comboEndShowCD = true;
            }
         }
         Global.g_NetEvents.dispatchEvent(new GameEvent("GAME_PLAY_THROW",_loc4_));
         BattleUtils.createData(param2.id,1);
      }
      
      private function checkDistance(param1:Number, param2:IroleData) : Number
      {
         if(m_nowTargetId == param2.id)
         {
            return param1;
         }
         var _loc3_:Number = Math.sqrt(Math.pow(param2.x - m_nowPosition.x,2) + Math.pow(param2.y - m_nowPosition.y,2));
         if(_loc3_ < param1)
         {
            return _loc3_;
         }
         return param1;
      }
      
      private function getNearEnemyExitBuff(param1:Array) : int
      {
         var _loc4_:Array = null;
         var _loc9_:HashMap = null;
         var _loc8_:int = 0;
         var _loc10_:int = 0;
         var _loc6_:Number = NaN;
         var _loc3_:Array = [];
         var _loc11_:int = 99999;
         var _loc7_:int = 0;
         _loc4_ = HitTestCampManage.getEnemyMap(3);
         for each(_loc9_ in _loc4_)
         {
            _loc3_.push(_loc9_.content);
            for each(var _loc5_:Dictionary in _loc3_)
            {
               for each(var _loc2_:IroleData in _loc5_)
               {
                  _loc8_ = 0;
                  _loc10_ = 0;
                  while(_loc10_ < param1.length)
                  {
                     _loc8_ = int(param1[_loc10_]);
                     if(SkillMeActControl.getInstance().checkBuff(_loc8_,_loc2_))
                     {
                        _loc6_ = checkDistance(_loc11_,_loc2_);
                        if(_loc6_ < _loc11_)
                        {
                           _loc11_ = _loc6_;
                           _loc7_ = int(_loc2_.id);
                        }
                        break;
                     }
                     _loc10_++;
                  }
               }
            }
         }
         return _loc7_;
      }
      
      public function getEnemyExsitBuff(param1:Array, param2:int = 0, param3:IroleData = null) : IroleData
      {
         var _loc13_:IroleData = null;
         var _loc6_:Array = null;
         var _loc12_:HashMap = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc7_:Number = NaN;
         var _loc5_:Array = [];
         var _loc10_:int = 99999;
         if(param2 == 0)
         {
            param2 = 3;
         }
         _loc6_ = HitTestCampManage.getEnemyMap(param2);
         for each(_loc12_ in _loc6_)
         {
            _loc5_.push(_loc12_.content);
            for each(var _loc11_:Dictionary in _loc5_)
            {
               for each(var _loc4_:IroleData in _loc11_)
               {
                  _loc8_ = 0;
                  _loc9_ = 0;
                  while(_loc9_ < param1.length)
                  {
                     _loc8_ = int(param1[_loc9_]);
                     if(SkillMeActControl.getInstance().checkBuff(_loc8_,_loc4_))
                     {
                        _loc7_ = checkDistance2Obj(_loc10_,param3,_loc4_);
                        if(_loc7_ < _loc10_)
                        {
                           _loc10_ = _loc7_;
                           _loc13_ = _loc4_;
                        }
                        break;
                     }
                     _loc9_++;
                  }
               }
            }
         }
         return _loc13_;
      }
      
      private function checkDistance2Obj(param1:int, param2:IroleData, param3:IroleData) : Number
      {
         if(param2.id == param3.id)
         {
            return param1;
         }
         var _loc4_:Number = Math.sqrt(Math.pow(param3.x - param2.x,2) + Math.pow(param3.y - param2.y,2));
         if(_loc4_ < param1)
         {
            return _loc4_;
         }
         return param1;
      }
      
      public function getNearEnemy(param1:int) : IroleData
      {
         var _loc7_:IroleData = null;
         var _loc4_:Array = null;
         var _loc8_:HashMap = null;
         var _loc10_:IroleData = null;
         var _loc6_:Number = NaN;
         if(param1 > 0)
         {
            _loc7_ = GameData.g_playerList.getPlayer(param1);
         }
         else if(param1 < 0)
         {
            _loc7_ = GameData.g_monsterList.getMonster(param1);
         }
         if(!_loc7_)
         {
            return null;
         }
         var _loc3_:Array = [];
         var _loc9_:int = 99999;
         _loc4_ = HitTestCampManage.getEnemyMap(_loc7_.social);
         for each(_loc8_ in _loc4_)
         {
            _loc3_.push(_loc8_.content);
            for each(var _loc5_:Dictionary in _loc3_)
            {
               for each(var _loc2_:IroleData in _loc5_)
               {
                  _loc6_ = checkDistance2Obj(_loc9_,_loc7_,_loc2_);
                  if(_loc6_ < _loc9_)
                  {
                     _loc9_ = _loc6_;
                     _loc10_ = _loc2_;
                  }
               }
            }
         }
         return _loc10_;
      }
      
      public function sendBulletHitTestNowMsg(param1:Array, param2:Array, param3:ShootData) : void
      {
         var _loc4_:Object = {};
         _loc4_.hitArr = param1;
         _loc4_.shootMovieID = param3.shootMovieID;
         _loc4_.shootID = param3.shootid;
         _loc4_.id = param3.id;
         _loc4_.dir = param3.dir;
         _loc4_.x = param3.x;
         _loc4_.y = param3.y;
         _loc4_.h = param3.h;
         _loc4_.xRange = param3.rangeX;
         _loc4_.yRange = param3.rangeY;
         _loc4_.zRange = param3.rangeZ;
         _loc4_.sendPlayerID = param3.sendPlayerID;
         _loc4_.hitItemArr = param2;
         _loc4_.lifecycle = param3.lifecycle + param3.hitSpace - param3.nextHitTime;
         _loc4_.targetId = 0;
         _loc4_.doubleHit = DoubleHitEffect.getInstance().getDoubleHitNum();
         Global.g_NetEvents.dispatchEvent(new GameEvent("GAME_FLY_HIT",_loc4_));
      }
      
      public function sendBulletWakeUpSubFlyItem(param1:ShootData) : void
      {
         var _loc2_:IroleData = null;
         var _loc3_:Object = {};
         _loc3_.hitArr = [];
         _loc3_.shootMovieID = param1.shootMovieID;
         _loc3_.shootID = param1.shootid;
         _loc3_.id = param1.id;
         _loc3_.dir = param1.dir;
         _loc3_.x = param1.x;
         _loc3_.y = param1.y;
         _loc3_.h = param1.h;
         _loc3_.xRange = param1.rangeX;
         _loc3_.yRange = param1.rangeY;
         _loc3_.zRange = param1.rangeZ;
         _loc3_.sendPlayerID = param1.sendPlayerID;
         _loc3_.hitItemArr = [];
         _loc3_.lifecycle = param1.lifecycle;
         if(param1.trajectory == 4)
         {
            if(param1.sendPlayerID > 0)
            {
               _loc2_ = GameData.g_playerList.getPlayer(param1.sendPlayerID);
            }
            else
            {
               _loc2_ = GameData.g_monsterList.getMonster(param1.sendPlayerID);
            }
            m_nowPosition = new Point(param1.x,param1.y);
            m_nowTargetId = param1.targetPlayerID;
            _loc3_.targetId = HitTestCampManage.getOneEnemy(_loc2_.social,2000,checkDistance);
         }
         else
         {
            _loc3_.targetId = 0;
         }
         _loc3_.doubleHit = DoubleHitEffect.getInstance().getDoubleHitNum();
         Global.g_NetEvents.dispatchEvent(new GameEvent("GAME_FLY_HIT",_loc3_));
      }
      
      public function sendSkillHitTestNowMsg(param1:Array, param2:Array, param3:IroleData, param4:SkillData) : void
      {
         var _loc5_:Array = [];
         _loc5_.push(param3.x);
         _loc5_.push(param3.y);
         _loc5_.push(param3.h);
         _loc5_.push(param4.id);
         _loc5_.push(param3.panelDir);
         _loc5_.push(DoubleHitEffect.getInstance().getDoubleHitNum());
         _loc5_.push(param1);
         _loc5_.push(param2);
         Global.g_NetEvents.dispatchEvent(new GameEvent("GAME_PLAY_ATTACT",_loc5_));
      }
      
      public function sendMeMoveCMD(param1:int = 1) : void
      {
         var _loc3_:PlayerData = GameData.me;
         if(staticCFG.isHideScene() && Boolean(GameData.g_isClassicMode))
         {
            return;
         }
         if(!_loc3_)
         {
            return;
         }
         if(MapSwitchControl.getInstance().isStartToSwitch)
         {
            return;
         }
         var _loc2_:Array = [];
         _loc2_.push(_loc3_.x);
         _loc2_.push(_loc3_.y);
         _loc2_.push(_loc3_.h);
         _loc2_.push(_loc3_.speed);
         _loc2_.push(_loc3_.speedY);
         _loc2_.push(_loc3_.dir);
         _loc2_.push(_loc3_.panelDir);
         _loc2_.push(_loc3_.actID);
         _loc2_.push(param1);
         Global.g_NetEvents.dispatchEvent(new GameEvent("GAME_ROLE_MOVE",_loc2_));
      }
   }
}

