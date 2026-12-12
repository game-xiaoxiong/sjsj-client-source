package control.skill
{
   import Loading.LoadingConf;
   import animation.ITween;
   import cfg.Global;
   import cfg.staticCFG;
   import control.MessageControl;
   import control.RenderControl;
   import control.TweenControl;
   import control.ai.MonsterEscapeControl;
   import control.buff.server.BuffDamageDelay;
   import control.data.DataMonsterControl;
   import control.data.DataSkillControl;
   import control.events.DamageDelayEvent;
   import control.events.SkillEvent;
   import control.hurt.HurtActControl;
   import control.player.ActionControl;
   import control.player.RolePlayerControl;
   import control.player.me.SkillMeActControl;
   import control.skill.act.SkillAct;
   import control.skill.act.SkillActAccumulate;
   import control.skill.act.SkillActBullet;
   import control.skill.act.SkillActCycle;
   import control.skill.act.SkillActSelectPoint;
   import control.vibrate.VibrateControl;
   import data.GameData;
   import data.HurtData;
   import data.IroleData;
   import data.MonsterData;
   import data.PlayerData;
   import data.RoleData;
   import data.ShootData;
   import data.map.MonsterInfo;
   import data.skill.SkillData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotXmlData;
   import debuge.DebugSkillAttactArea;
   import event.GameEvent;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import func.orbment.skill.OrbmentSkillConfig;
   import func.orbment.skillAnimation.OrbmentSkillAnimationControl;
   import net.protocol.fight.Send;
   import render.IRenderItem;
   import render.role.Player;
   import render.sceneEffect.SelectCircle;
   import soundPlayer.EffectSoundControl;
   import ui.profile.RoleInfoManager;
   import ui.prompt.PromptControl;
   import ui.shortcut.ShortcutControl;
   import ui.story.NewStoryModule;
   import utils.DateManage;
   
   public class SkillActControl extends EventDispatcher implements ITween
   {
      
      private static var g_instance:SkillActControl;
      
      private var m_actSkillDic:Dictionary;
      
      private var m_actBulletDic:Dictionary;
      
      private var m_damageDelayDic:Dictionary;
      
      private var m_selectCircle:IRenderItem;
      
      private var m_isPrepareSkill:Boolean;
      
      private var m_damageShootDelayDic:Dictionary;
      
      public var comboSkillIndex:int;
      
      private var m_skillHurtDic:Dictionary;
      
      public var lastReleaseSkillX:int;
      
      public var lastReleaseSkillY:int;
      
      public var stopComboTime:int;
      
      public var autoEndComboSkill:int;
      
      private var m_mcHeiMu:Sprite;
      
      private var m_layer:Sprite;
      
      public var should_remove_movie:Boolean = false;
      
      public function SkillActControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单列");
         }
         init();
      }
      
      public static function getInstance() : SkillActControl
      {
         if(g_instance == null)
         {
            g_instance = new SkillActControl();
         }
         return g_instance;
      }
      
      public function get isPrepareSkill() : Boolean
      {
         return m_isPrepareSkill;
      }
      
      public function set isPrepareSkill(param1:Boolean) : void
      {
         this.m_isPrepareSkill = param1;
      }
      
      private function init() : void
      {
         m_actSkillDic = new Dictionary();
         m_damageDelayDic = new Dictionary();
         m_actBulletDic = new Dictionary();
         m_damageShootDelayDic = new Dictionary();
         m_skillHurtDic = new Dictionary();
      }
      
      public function getSkillDamageDelayTimer(param1:int, param2:int) : SkillDamageDelayTimer
      {
         return m_damageDelayDic[param1 + ":" + param2];
      }
      
      public function getActSkill(param1:int) : ISkillAct
      {
         return m_actSkillDic[param1];
      }
      
      public function getBulletByList(param1:Array) : ISkillAct
      {
         var _loc3_:ShootData = null;
         var _loc4_:Array = [];
         for each(var _loc2_:int in param1)
         {
            _loc3_ = DataSkillControl.getInstance().getShootSkillDataFromListOrXML(_loc2_);
            if(_loc3_)
            {
               _loc4_ = _loc4_.concat(_loc3_.subFlyItem);
            }
         }
         _loc4_ = _loc4_.concat(param1);
         for each(var _loc5_:ISkillAct in m_actBulletDic)
         {
            if(_loc4_.indexOf(_loc5_.bulletData.shootid) >= 0)
            {
               return _loc5_;
            }
         }
         return null;
      }
      
      public function actBullet(param1:ShootData) : void
      {
         var _loc3_:SkiilShootDamageDelayTimer = addShootDamageDelayTimer(param1);
         var _loc2_:ISkillAct = new SkillActBullet(param1,_loc3_);
         m_actBulletDic[param1.id] = _loc2_;
         _loc2_.addEventListener("complete",onSkillActBulletComplete);
         if(param1.sendPlayerID <= 0 || param1.sendPlayerID == GameData.g_id)
         {
            _loc2_.addEventListener("startHistest",onBulletHitTest);
         }
         TweenControl.getInstance().addTween(_loc2_);
         GameData.g_shootList.addShoot(param1.id,param1);
      }
      
      private function onBulletHitTest(param1:SkillEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ISkillAct = param1.target as ISkillAct;
         if(_loc2_.bulletData.attackOne != 0 && Boolean(_loc2_.bulletData.attacked))
         {
            return;
         }
         SkillHitTestControl.getInstance().bulletHitTestNow(_loc2_.bulletData);
         if(_loc2_.bulletData && _loc2_.bulletData.sendPlayerID == GameData.g_id && _loc2_.bulletData.hitActNext && _loc2_.bulletData.attacked)
         {
            SkillMeActControl.getInstance().castCurMoveSkill(new Point(_loc2_.bulletData.x,_loc2_.bulletData.y - _loc2_.bulletData.rangeY / 2));
         }
         DebugSkillAttactArea.getInstance().drawBulletHitTest(_loc2_.bulletData);
         if(_loc2_.bulletData.rangeExpand && _loc2_.bulletData.rangeExpand.length)
         {
            _loc3_ = int(_loc2_.bulletData.rangeExpandTimes);
            _loc2_.bulletData.rangeX += int(_loc2_.bulletData.rangeExpand[0]);
            _loc2_.bulletData.rangeY += int(_loc2_.bulletData.rangeExpand[1]) * 2;
            if(_loc2_.bulletData.trajectory != 1)
            {
               _loc2_.bulletData.y += Number(_loc2_.bulletData.rangeExpand[1]);
            }
            _loc2_.bulletData.rangeExpandTimes = _loc3_ + 1;
         }
      }
      
      private function onSkillActBulletComplete(param1:Event) : void
      {
         var _loc2_:ISkillAct = param1.target as ISkillAct;
         TweenControl.getInstance().removeTween(_loc2_);
         _loc2_.removeEventListener("complete",onSkillActBulletComplete);
         _loc2_.removeEventListener("startHistest",onBulletHitTest);
         delete m_actBulletDic[_loc2_.bulletData.id];
         _loc2_.destroy();
      }
      
      private function killSkillActBullet(param1:ShootData) : void
      {
         var _loc2_:ISkillAct = this.m_actBulletDic[param1.id];
         if(_loc2_)
         {
            TweenControl.getInstance().removeTween(_loc2_);
            _loc2_.removeEventListener("complete",this.onSkillActBulletComplete);
            _loc2_.removeEventListener("startHistest",this.onBulletHitTest);
            _loc2_.destroy();
            delete this.m_actBulletDic[param1.id];
         }
      }
      
      public function killSkillActBulletById(param1:int) : void
      {
         var _loc2_:ISkillAct = this.m_actBulletDic[param1];
         if(_loc2_)
         {
            TweenControl.getInstance().removeTween(_loc2_);
            _loc2_.removeEventListener("complete",this.onSkillActBulletComplete);
            _loc2_.removeEventListener("startHistest",this.onBulletHitTest);
            _loc2_.destroy();
            delete this.m_actBulletDic[param1];
         }
      }
      
      public function releasSkillFromServer(param1:SkillData, param2:IroleData) : void
      {
         var _loc3_:ISkillAct = getActSkill(param2.id);
         if(_loc3_)
         {
            if(_loc3_.skillData.id == param1.id)
            {
               _loc3_.releaseFromServer();
            }
         }
      }
      
      public function actSkill(param1:SkillData, param2:IroleData, param3:Boolean = false) : ISkillAct
      {
         var _loc5_:Boolean = false;
         if(param1.isReleaseWhenHurt == 1 || param1.isReleaseWhenHurt == 2)
         {
            _loc5_ = GameData.g_deathFakeRelive && param1.prevAction[0] == 13;
            if(param2.id == GameData.g_id && (param2.isDead && !_loc5_))
            {
               return null;
            }
            if(param1.isShowAct)
            {
               HurtActControl.getInstance().killHurtActByRoleID(param2.id);
            }
         }
         else if(HurtActControl.getInstance().isHurting(param2) && !param1.canUseInGround && (GameData.me.id == param2.id && !SkillMeActControl.getInstance().checkInBuffStateCanUse(param1)))
         {
            return null;
         }
         if(param2.id == GameData.g_id)
         {
            GameData.me.curSkillGroup = param1.group;
            GameData.me.hasMiss = false;
            GameData.me.hasHitStop = false;
         }
         if(param2 is PlayerData && OrbmentSkillConfig.getInstance().checkIsOrbmentSkill(param1.id))
         {
            switch(int(param1.type) - 1)
            {
               case 0:
               case 1:
               case 3:
               case 4:
               case 5:
               case 7:
               case 14:
               case 16:
                  trace("使用星魂技能:",param1.id,"类型:",param1.type);
                  OrbmentSkillAnimationControl.getInstance().showAnimation(param2 as PlayerData,param1);
            }
         }
         else if(param2 is PlayerData && param1.boxid == 10)
         {
            trace("使用CP技能:",param1.id,"类型:",param1.type);
            OrbmentSkillAnimationControl.getInstance().showAnimation(param2 as PlayerData,param1);
         }
         param2.curSkillID = param1.id;
         if(param2 is PlayerData)
         {
            param2.curSkillSuit = param2.buffSuitId;
         }
         if(param1.isShowAct)
         {
            param2.dir = 0;
            param2.jumpSpeedX = 0;
         }
         killSkillAct(param2);
         if(param1.isEffectByGravity == 0)
         {
            ActionControl.getInstance().forceRemoveJumpUpAndDown(param2);
         }
         else
         {
            ActionControl.getInstance().removeJumpUpAndDownNormally(param2);
            ActionControl.getInstance().startJumpOnCasterSkill(param1,param2);
         }
         var _loc4_:ISkillAct = getSkillAct(param1,param2,param3);
         _loc4_.addEventListener("complete",onSkillActComplete);
         if(!param1.castByServer)
         {
            _loc4_.act();
         }
         EffectSoundControl.getInstance().addEffectSound(param1.actSound,3);
         m_actSkillDic[param2.id] = _loc4_;
         TweenControl.getInstance().addTween(_loc4_);
         actVibrate(param2,param1);
         if(param2.id == GameData.me.id)
         {
            if(param1.boxid == 8)
            {
               ShortcutControl.getInstance().getShortcutView().showComboEffect();
               if(param1.repeatAction && param1.repeatAction.length > 0 || param1.comboPrevSkill.length == 0)
               {
                  if(GameData.me.soulID == 10207)
                  {
                     if(SkillMeActControl.getInstance().checkBuff(12070400))
                     {
                        ShortcutControl.getInstance().getShortcutView().showFlagEffect(true);
                     }
                  }
                  else
                  {
                     ShortcutControl.getInstance().getShortcutView().showFlagEffect(true);
                  }
               }
            }
            if(param1.type == 13)
            {
               this.lastReleaseSkillX = param2.x;
               this.lastReleaseSkillY = param2.y;
            }
         }
         showPlayerHandler(param2,param1);
         var _loc6_:Boolean = (param2 as RoleData).skinItem > 0;
         onShowAwakeSkillMovie(param1.id,_loc6_);
         return _loc4_;
      }
      
      public function showPlayerHandler(param1:IroleData, param2:SkillData) : void
      {
         var _loc3_:Player = RolePlayerControl.getInstance().getPlayer(param1.id) as Player;
         if(param2.boxid == 8)
         {
            if(_loc3_)
            {
               if(param2.id == 211406012)
               {
                  _loc3_.visible = false;
               }
               if(param2.id == 211406014)
               {
                  _loc3_.visible = true;
               }
            }
         }
         else if(_loc3_ && !_loc3_.visible)
         {
            _loc3_.visible = true;
         }
      }
      
      public function killActWhenChangeSoul(param1:IroleData) : void
      {
         param1.curSkillID = 0;
         should_remove_movie = true;
         killSkillAct(param1);
         if(param1.id > 0)
         {
            ActionControl.getInstance().renewPlayerDirPanelDirActId(param1,-1,true);
         }
         this.removeSelectCircleWhenHurt(param1.id);
      }
      
      private function getSkillAct(param1:SkillData, param2:IroleData, param3:Boolean = false) : ISkillAct
      {
         var _loc4_:ISkillAct = null;
         var _loc5_:SkillDamageDelayTimer = null;
         var _loc8_:SkillData = null;
         var _loc9_:Array = null;
         var _loc10_:Array = null;
         var _loc6_:BuffDamageDelay = null;
         var _loc7_:int = 0;
         switch(int(param1.type) - 1)
         {
            case 0:
            case 1:
            case 4:
            case 5:
            case 7:
            case 8:
            case 10:
            case 11:
            case 12:
            case 13:
            case 14:
            case 15:
            case 16:
               _loc8_ = null;
               if(param2.buffContainer && param2.buffContainer.damageDelay())
               {
                  _loc8_ = param1.clone();
                  _loc9_ = param2.buffContainer.getBuffByType(27);
                  if(_loc9_.length > 0)
                  {
                     _loc10_ = [];
                     _loc6_ = _loc9_[0] as BuffDamageDelay;
                     _loc7_ = 1;
                     while(_loc7_ < _loc6_.data.values.length)
                     {
                        _loc10_[_loc7_ - 1] = _loc6_.data.values[_loc7_];
                        _loc7_++;
                     }
                     _loc8_.damageDelay = _loc10_;
                  }
                  _loc5_ = addDamageDelayTimer(param2,_loc8_);
                  _loc4_ = new SkillAct(_loc8_,param2,_loc5_);
               }
               else
               {
                  _loc5_ = addDamageDelayTimer(param2,param1);
                  _loc4_ = new SkillAct(param1,param2,_loc5_);
               }
               break;
            case 3:
               _loc4_ = new SkillActAccumulate(param1,param2);
               break;
            case 6:
               _loc4_ = new SkillActSelectPoint(param1,param2,param3);
               break;
            case 9:
               _loc4_ = new SkillActCycle(param1,param2,param3);
         }
         return _loc4_;
      }
      
      private function onSkillCompleteAction(param1:IroleData, param2:SkillData) : void
      {
         if(param1.id == GameData.g_id)
         {
            if(m_skillHurtDic[param2.id])
            {
               if(param2.completeAction == 1)
               {
                  autoTurnDir(param1);
               }
               delete m_skillHurtDic[param2.id];
            }
            if(param2.completeAction == 2)
            {
               autoTurnDir(param1);
            }
         }
      }
      
      private function autoTurnDir(param1:IroleData) : void
      {
         if(param1.panelDir == -1)
         {
            param1.dir = 10;
         }
         else if(param1.panelDir == 1)
         {
            param1.dir = 8;
         }
         param1.panelDir = -param1.panelDir;
         MessageControl.getInstance().sendMeMoveCMD(0);
         trace("Tween结束，发送玩家移动数据");
      }
      
      public function addSkillHurtDic(param1:HurtData) : void
      {
         m_skillHurtDic[param1.m_skillID] = param1;
      }
      
      private function onSkillActComplete(param1:Event) : void
      {
         var _loc6_:SkillData = null;
         var _loc3_:SoulSlotXmlData = null;
         var _loc4_:ISkillAct = param1.target as ISkillAct;
         var _loc5_:IroleData = _loc4_.target as IroleData;
         var _loc2_:int = 0;
         var _loc7_:int = 0;
         if(_loc4_.skillData)
         {
            _loc2_ = int(_loc4_.skillData.id);
            _loc7_ = int(_loc4_.skillData.type);
         }
         if(_loc5_.id == GameData.me.id)
         {
         }
         _loc5_.curSkillID = 0;
         killSkillAct(_loc5_);
         if(_loc5_.id > 0)
         {
            autoEndComboSkill = 0;
            _loc6_ = GameData.g_skillAll.getSkill(_loc2_);
            if(_loc6_.completeAutoSkill > 0)
            {
               autoEndComboSkill = _loc6_.completeAutoSkill;
               this.autoUseProtectSkill();
            }
            else if(_loc2_ != 21000099 && _loc7_ != 10)
            {
               if(_loc6_ && (_loc6_.boxid == 8 || _loc6_.repeatAction.length > 1 && _loc6_.repeatAction[0] == 50))
               {
                  if(_loc6_.repeatAction.length > 1 && _loc6_.repeatAction[0] == 50)
                  {
                     stopComboTime = _loc6_.repeatAction[1];
                     ActionControl.getInstance().renewPlayerDirPanelDirActId(_loc5_,50,true);
                  }
                  else
                  {
                     stopComboTime = 1100;
                  }
                  if(GameData.me.id == _loc5_.id)
                  {
                     ShortcutControl.getInstance().getShortcutView().showComboEffect(true);
                  }
                  if(_loc5_.id == GameData.me.id && _loc6_.boxid == 8)
                  {
                     if(GameData.me)
                     {
                        _loc3_ = SoulModel.getInstance().getAttrKeyBox().getValue(GameData.me.soulID);
                        if(_loc3_)
                        {
                           autoEndComboSkill = _loc3_.hSkillProtect;
                        }
                     }
                  }
               }
               else
               {
                  ActionControl.getInstance().renewPlayerDirPanelDirActId(_loc5_,-1,true);
               }
            }
            else if(_loc7_ == 10)
            {
               ActionControl.getInstance().renewPlayerDirPanelDirActId(_loc5_,-1,true,-1,false,false);
            }
            else
            {
               ActionControl.getInstance().renewPlayerDirPanelDirActId(_loc5_,-1,true,-1,false,true);
            }
         }
      }
      
      private function actVibrate(param1:IroleData, param2:SkillData) : void
      {
         if(param2.quiverTime > 0 && param2.quiverID != 0)
         {
            VibrateControl.getInstance().addVibrateByCFGID(param1.id,Global.g_SceneManager,param2.quiverID,param2.quiverTime);
         }
      }
      
      private function addDamageDelayTimer(param1:IroleData, param2:SkillData) : SkillDamageDelayTimer
      {
         var _loc3_:SkillDamageDelayTimer = null;
         if(m_damageDelayDic[param1.id + ":" + param2.id])
         {
            _loc3_ = m_damageDelayDic[param1.id + ":" + param2.id] as SkillDamageDelayTimer;
            _loc3_.removeEventListener(DamageDelayEvent.COMPLETE,onDamageDelayTimerComplete);
            TweenControl.getInstance().removeTween(_loc3_);
            m_damageDelayDic[param1.id + ":" + param2.id] = null;
         }
         var _loc4_:SkillDamageDelayTimer = new SkillDamageDelayTimer(param2);
         _loc4_.addEventListener(DamageDelayEvent.COMPLETE,onDamageDelayTimerComplete);
         m_damageDelayDic[param1.id + ":" + param2.id] = _loc4_;
         TweenControl.getInstance().addTween(_loc4_);
         return _loc4_;
      }
      
      public function removeDamageDelayTimer(param1:int, param2:int) : void
      {
         var _loc3_:SkillDamageDelayTimer = null;
         if(m_damageDelayDic[param1 + ":" + param2])
         {
            _loc3_ = m_damageDelayDic[param1 + ":" + param2] as SkillDamageDelayTimer;
            _loc3_.removeEventListener(DamageDelayEvent.COMPLETE,onDamageDelayTimerComplete);
            TweenControl.getInstance().removeTween(_loc3_);
            m_damageDelayDic[param1 + ":" + param2] = null;
         }
      }
      
      private function onDamageDelayTimerComplete(param1:Event) : void
      {
         var _loc2_:SkillDamageDelayTimer = param1.target as SkillDamageDelayTimer;
         _loc2_.removeEventListener("complete",onDamageDelayTimerComplete);
         TweenControl.getInstance().removeTween(_loc2_);
      }
      
      public function setDamageDelayMsgArrive(param1:int, param2:int) : void
      {
         var _loc3_:SkillDamageDelayTimer = m_damageDelayDic[param1 + ":" + param2];
         if(_loc3_)
         {
            _loc3_.setarrive();
         }
      }
      
      public function setMissMsgArrive(param1:int, param2:int) : void
      {
         if(param1 != GameData.g_id)
         {
            return;
         }
         var _loc3_:SkillDamageDelayTimer = m_damageDelayDic[param1 + ":" + param2];
         if(_loc3_)
         {
            _loc3_.setMissArrive();
         }
      }
      
      public function killSkillWhenJumpDownComplete(param1:IroleData) : void
      {
         killSkillAct(param1);
         param1.curSkillID = 0;
         if(param1)
         {
            if(param1.actID == 50)
            {
               ActionControl.getInstance().renewPlayerDirPanelDirActId(param1,50);
            }
            else
            {
               ActionControl.getInstance().renewPlayerDirPanelDirActId(param1);
            }
         }
      }
      
      public function killSkillWhenCanelFromOtherPlayer(param1:IroleData) : void
      {
         VibrateControl.getInstance().removeVibrateByOwnerID(param1.id);
         this.killSkillWhenJumpDownComplete(param1);
      }
      
      public function checkIsInterruptSkill(param1:int) : Boolean
      {
         var _loc2_:Player = RolePlayerControl.getInstance().getPlayer(param1) as Player;
         if(_loc2_ && _loc2_.checkInNotInterruptAction())
         {
            return false;
         }
         return true;
      }
      
      public function killSkillWhenHurtByOtherRole(param1:IroleData) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.jumpSpeedX = 0;
         param1.curSkillID = 0;
         this.recoverCoolTime(param1);
         should_remove_movie = true;
         if(checkIsInterruptSkill(param1.id))
         {
            this.killSkillAct(param1);
         }
      }
      
      private function recoverCoolTime(param1:IroleData) : void
      {
         var _loc2_:ISkillAct = m_actSkillDic[param1.id];
         if(_loc2_ && _loc2_.cancel() && _loc2_.skillData)
         {
            _loc2_.skillData.coolTime = 0;
         }
      }
      
      public function killSkillWhenPrepareByBuff(param1:IroleData, param2:Boolean = false) : void
      {
         var _loc4_:SkillData = null;
         var _loc3_:ISkillAct = this.getActSkill(param1.id);
         if(_loc3_)
         {
            if(_loc3_.cancel() || param2)
            {
               _loc4_ = _loc3_.skillData;
               should_remove_movie = true;
               this.killSkillAct(param1);
               VibrateControl.getInstance().removeVibrateByOwnerID(param1.id);
            }
         }
      }
      
      private function killSkillAct(param1:IroleData) : void
      {
         var _loc4_:int = 0;
         var _loc2_:MonsterInfo = null;
         if(GameData.me.id == param1.id)
         {
            _loc4_ = 33;
         }
         if(should_remove_movie)
         {
            this.removeAwakeSkillMovie();
            should_remove_movie = false;
         }
         var _loc3_:ISkillAct = m_actSkillDic[param1.id] as ISkillAct;
         if(_loc3_ != null)
         {
            if(param1.id == GameData.me.id)
            {
               _loc3_.skillData.completeTime = DateManage.getInstance().getTime().time;
               if(_loc3_.skillData.lockTime && _loc3_.skillData.lockTime.length > 0)
               {
                  if(_loc3_.skillData.id == _loc3_.skillData.firstSkill)
                  {
                     comboSkillIndex = 1;
                  }
                  else if(_loc3_.skillData.id / 10000000 < 10)
                  {
                     comboSkillIndex = 1;
                  }
                  else if(GameData.me.soulID == 10203 && (!_loc3_.skillData.comboPrevSkill || _loc3_.skillData.comboPrevSkill.length == 0))
                  {
                     comboSkillIndex = 1;
                  }
                  else
                  {
                     comboSkillIndex = _loc3_.skillData.id % 10;
                  }
               }
            }
            if(param1.id < 0)
            {
               _loc2_ = DataMonsterControl.getInstance().getMonInfo(param1.classID);
               if(_loc2_ && _loc2_.clientAI)
               {
                  if(_loc3_.skillData)
                  {
                     trace("  killSkillAct =" + param1.classID + " skilId =  " + _loc3_.skillData.id);
                     if(MonsterData(param1).monsetAIData.checkCompleteComboSkill(_loc3_.skillData.id))
                     {
                        MonsterData(param1).monsetAIData.lastEscapeTime = DateManage.getInstance().getTime().time;
                        MonsterEscapeControl.getInstance().doEscape(MonsterData(param1));
                     }
                  }
               }
            }
            onSkillCompleteAction(param1,_loc3_.skillData);
            TweenControl.getInstance().removeTween(_loc3_);
            SkillMeActControl.getInstance().removeSkillActHitTestListener(_loc3_);
            _loc3_.removeEventListener("complete",onSkillActComplete);
            _loc3_.destroy();
            delete m_actSkillDic[param1.id];
         }
      }
      
      public function showSelectCircle(param1:int, param2:int) : void
      {
         if(this.m_selectCircle == null)
         {
            this.m_selectCircle = new SelectCircle(Global.g_ResourcesManager);
         }
         Global.g_SceneManager.addChildToScene(this.m_selectCircle.self,3);
         this.m_selectCircle.x = GameData.me.x + param1;
         this.m_selectCircle.y = GameData.me.y + param2;
         this.m_selectCircle.destroy();
         RenderControl.getInstance().addItem(this.m_selectCircle);
      }
      
      public function moveCircle(param1:int, param2:int) : void
      {
         if(this.m_selectCircle)
         {
            (m_selectCircle as SelectCircle).blockMove = true;
            this.m_selectCircle.x = param1;
            this.m_selectCircle.y = param2;
         }
      }
      
      public function removeSelectCircle() : void
      {
         if(this.m_selectCircle == null)
         {
            return;
         }
         if(this.m_selectCircle.self.parent)
         {
            this.m_selectCircle.self.parent.removeChild(this.m_selectCircle.self);
         }
         RenderControl.getInstance().removeItem(this.m_selectCircle);
         (m_selectCircle as SelectCircle).blockMove = false;
      }
      
      public function removeSelectCircleWhenHurt(param1:int) : void
      {
         if(param1 == GameData.g_id)
         {
            this.removeSelectCircle();
         }
      }
      
      public function getSelectCircleXY() : Point
      {
         return new Point(this.m_selectCircle.x,this.m_selectCircle.y);
      }
      
      public function refresh(param1:int) : void
      {
         this.propCoolTimeRefur(param1);
         this.skillCoolTimeRefur(param1);
         this.skillComboRefur(param1);
      }
      
      private function skillComboRefur(param1:int) : void
      {
         if(stopComboTime > 0)
         {
            stopComboTime -= param1;
         }
         if(stopComboTime == 0 || stopComboTime < 0)
         {
            if(GameData.me)
            {
               if(GameData.me.actID == 50)
               {
                  GameData.me.actID = 1;
                  if(ShortcutControl.getInstance().getShortcutView())
                  {
                     ShortcutControl.getInstance().getShortcutView().showComboEffect();
                  }
                  if(autoEndComboSkill > 0)
                  {
                     autoUseProtectSkill();
                  }
               }
               else
               {
                  if(ShortcutControl.getInstance().getShortcutView())
                  {
                     ShortcutControl.getInstance().getShortcutView().showComboEffect();
                  }
                  if(autoEndComboSkill > 0)
                  {
                     if(GameData.me.curSkillID == 0)
                     {
                        autoUseProtectSkill();
                     }
                  }
               }
            }
         }
      }
      
      private function autoUseProtectSkill() : void
      {
         var _loc3_:Player = null;
         if(autoEndComboSkill == 211406014)
         {
            _loc3_ = RolePlayerControl.getInstance().getPlayer(GameData.me.id) as Player;
            if(_loc3_)
            {
               _loc3_.visible = true;
            }
         }
         var _loc1_:SkillData = GameData.g_skillList.getSkill(autoEndComboSkill);
         var _loc2_:Array = [];
         if(_loc1_)
         {
            _loc2_.push(autoEndComboSkill);
            if(!LoadingConf.g_releaseVer)
            {
               PromptControl.getInstance().autoDestroyText("触发终结技保护技能:" + autoEndComboSkill);
            }
            _loc2_.push(GameData.me.panelDir);
            _loc2_.push(GameData.me.x);
            _loc2_.push(GameData.me.y);
            _loc2_.push(GameData.me.h);
            _loc2_.push(GameData.me.skillReleaseX);
            _loc2_.push(GameData.me.skillReleaseY);
            _loc2_.push(0);
            Global.g_NetEvents.dispatchEvent(new GameEvent("GAME_PLAY_THROW",_loc2_));
         }
         autoEndComboSkill = 0;
      }
      
      private function skillCoolTimeRefur(param1:int) : void
      {
         var _loc2_:SkillData = null;
         var _loc7_:SkillData = null;
         var _loc3_:Array = GameData.g_skillList.getValues();
         var _loc6_:Boolean = false;
         var _loc5_:int = 0;
         for each(_loc2_ in _loc3_)
         {
            if(_loc2_.coolTime > 0)
            {
               _loc2_.coolTime -= param1;
               if(_loc2_.coolTime < 0)
               {
                  _loc2_.coolTime = 0;
               }
               if(_loc2_.coolTime == 0)
               {
                  _loc6_ = true;
                  _loc2_.useKeyCode = 0;
                  if(_loc2_.cdAddBuff && _loc2_.cdAddBuff.length > 0)
                  {
                     _loc5_ = int(_loc2_.id);
                  }
               }
            }
         }
         if(LoadingConf.g_isMobile && _loc6_)
         {
            RoleInfoManager.updateSkillBtnStatus();
         }
         var _loc4_:Array = GameData.g_tempSkillList.getValues();
         for each(_loc7_ in _loc4_)
         {
            if(_loc7_.coolTime > 0)
            {
               _loc7_.coolTime -= param1;
               if(_loc7_.coolTime < 0)
               {
                  _loc7_.coolTime = 0;
               }
            }
         }
         if(_loc5_ > 0)
         {
            Send.sendPlayerSkillCdDown(_loc5_);
         }
      }
      
      private function resetSkillCoolTime() : void
      {
         var _loc2_:Array = null;
         var _loc1_:SkillData = null;
         if(staticCFG.GameArea == 1 || Boolean(staticCFG.isCommonArea()))
         {
            _loc2_ = GameData.g_skillList.getValues();
            for each(_loc1_ in _loc2_)
            {
               _loc1_.coolTime = 0;
            }
         }
      }
      
      private function propCoolTimeRefur(param1:int) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:int = 0;
         for each(_loc3_ in GameData.g_propCool.keys())
         {
            _loc2_ = int(GameData.g_propCool.getValue(_loc3_));
            if(_loc2_ > 0)
            {
               _loc2_ -= param1;
               _loc2_ = int(_loc2_ < 0 ? 0 : _loc2_);
               if(_loc2_ <= 0)
               {
                  GameData.g_propCool.remove(_loc3_);
               }
               else
               {
                  GameData.g_propCool.put(_loc3_,_loc2_);
               }
            }
         }
      }
      
      public function clear() : void
      {
         var _loc3_:ISkillAct = null;
         var _loc1_:ISkillAct = null;
         var _loc2_:SkillDamageDelayTimer = null;
         var _loc4_:SkiilShootDamageDelayTimer = null;
         for each(_loc3_ in m_actSkillDic)
         {
            TweenControl.getInstance().removeTween(_loc3_);
            SkillMeActControl.getInstance().removeSkillActHitTestListener(_loc3_);
            _loc3_.removeEventListener("complete",onSkillActComplete);
            _loc3_.destroy();
         }
         m_actSkillDic = new Dictionary();
         for each(_loc1_ in this.m_actBulletDic)
         {
            TweenControl.getInstance().removeTween(_loc1_);
            _loc1_.removeEventListener("complete",onSkillActBulletComplete);
            _loc1_.removeEventListener("startHistest",onBulletHitTest);
            _loc1_.destroy();
         }
         m_actBulletDic = new Dictionary();
         for each(_loc2_ in m_damageDelayDic)
         {
            if(_loc2_)
            {
               _loc2_.removeEventListener("complete",onDamageDelayTimerComplete);
               TweenControl.getInstance().removeTween(_loc2_);
            }
         }
         m_damageDelayDic = new Dictionary();
         for each(_loc4_ in m_damageShootDelayDic)
         {
            _loc4_.removeEventListener("complete",onDamageShootDelayTimerComplete);
            TweenControl.getInstance().removeTween(_loc4_);
         }
         m_damageShootDelayDic = new Dictionary();
         resetSkillCoolTime();
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
      
      private function addShootDamageDelayTimer(param1:ShootData) : SkiilShootDamageDelayTimer
      {
         var _loc2_:SkiilShootDamageDelayTimer = null;
         PromptControl.getInstance().debugText(param1.id.toString());
         if(m_damageShootDelayDic[param1.id])
         {
            _loc2_ = m_damageShootDelayDic[param1.id] as SkiilShootDamageDelayTimer;
            _loc2_.removeEventListener(DamageDelayEvent.COMPLETE,onDamageShootDelayTimerComplete);
            TweenControl.getInstance().removeTween(_loc2_);
            m_damageShootDelayDic[param1.id] = null;
         }
         var _loc3_:SkiilShootDamageDelayTimer = new SkiilShootDamageDelayTimer(param1);
         _loc3_.addEventListener(DamageDelayEvent.COMPLETE,onDamageShootDelayTimerComplete);
         m_damageShootDelayDic[param1.id] = _loc3_;
         TweenControl.getInstance().addTween(_loc3_);
         return _loc3_;
      }
      
      private function onDamageShootDelayTimerComplete(param1:Event) : void
      {
         var _loc2_:SkiilShootDamageDelayTimer = param1.target as SkiilShootDamageDelayTimer;
         _loc2_.removeEventListener("complete",onDamageShootDelayTimerComplete);
         TweenControl.getInstance().removeTween(_loc2_);
      }
      
      public function getSkillShootDamageDelayTimer(param1:int) : SkiilShootDamageDelayTimer
      {
         return m_damageShootDelayDic[param1];
      }
      
      public function setDamageShootDelayMsgArrive(param1:int) : void
      {
         var _loc2_:SkiilShootDamageDelayTimer = m_damageShootDelayDic[param1];
         if(_loc2_)
         {
            _loc2_.setarrive();
         }
      }
      
      public function setShootMissMsgArrive(param1:int) : void
      {
         var _loc2_:SkiilShootDamageDelayTimer = m_damageShootDelayDic[param1];
         if(_loc2_)
         {
            _loc2_.setMissArrive();
         }
      }
      
      public function onShowAwakeSkillMovie(param1:int, param2:Boolean = false) : void
      {
         var _loc4_:String = null;
         var _loc6_:Array = null;
         var _loc5_:SkillData = null;
         if(m_mcHeiMu && m_mcHeiMu.parent)
         {
            PromptControl.getInstance().debugText("迟到的不了了之");
            return;
         }
         if(m_layer == null)
         {
            m_layer = Global.g_SceneManager.getLayer(11);
         }
         var _loc3_:Object = DataSkillControl.getInstance().getAwakeSkillObjBySkillId(param1);
         if(_loc3_)
         {
            _loc4_ = String(_loc3_.MovieName);
            _loc6_ = String(_loc3_.postion).split(/,/);
            NewStoryModule.getInstance().onPlayStoryMovie(_loc4_,null,false,_loc6_[0],_loc6_[1],2,1,param2);
            if(m_mcHeiMu == null)
            {
               m_mcHeiMu = new Sprite();
               m_mcHeiMu.graphics.beginFill(0,0.8);
               m_mcHeiMu.graphics.drawRect(0,0,1000,800);
               m_mcHeiMu.graphics.endFill();
               m_layer.addChildAt(m_mcHeiMu,0);
            }
            else
            {
               m_layer.addChildAt(m_mcHeiMu,0);
            }
         }
         else
         {
            _loc5_ = GameData.g_skillList.getSkill(param1);
            if(_loc5_ && (_loc5_.boxid == 8 || _loc5_.boxid == 14 && _loc5_.id % 10 == 3))
            {
               onShowHeiMu();
            }
         }
      }
      
      private function onShowHeiMu() : void
      {
         if(m_mcHeiMu == null)
         {
            m_mcHeiMu = new Sprite();
            m_mcHeiMu.graphics.beginFill(0,0.8);
            m_mcHeiMu.graphics.drawRect(0,0,1000,800);
            m_mcHeiMu.graphics.endFill();
            m_layer.addChildAt(m_mcHeiMu,0);
         }
         else
         {
            m_layer.addChildAt(m_mcHeiMu,0);
         }
      }
      
      private function onShowMovieEnd(param1:String) : void
      {
         if(m_mcHeiMu.parent)
         {
            m_mcHeiMu.parent.removeChild(m_mcHeiMu);
         }
      }
      
      public function removeAwakeSkillMovie() : void
      {
         if(m_mcHeiMu && m_mcHeiMu.parent)
         {
            m_mcHeiMu.parent.removeChild(m_mcHeiMu);
         }
      }
      
      public function testMovie() : void
      {
         onShowAwakeSkillMovie(20210601);
      }
   }
}

