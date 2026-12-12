package control.player.me
{
   import Loading.LoadingConf;
   import animation.ITween;
   import cfg.staticCFG;
   import control.KeyControl;
   import control.MessageControl;
   import control.TweenControl;
   import control.buff.IBuff;
   import control.buff.IBuffContainer;
   import control.data.DataSkillControl;
   import control.events.SkillEvent;
   import control.hurt.HurtActControl;
   import control.map.MapControl;
   import control.map.MapGridControl;
   import control.pass.PassControl;
   import control.player.RoleBulletControl;
   import control.player.RoleMonsterControl;
   import control.player.RolePlayerControl;
   import control.room.RoomControl;
   import control.skill.HitTestCampManage;
   import control.skill.ISkillAct;
   import control.skill.SkillActControl;
   import control.skill.SkillHitTestControl;
   import control.skill.act.SkillActAccumulate;
   import control.skill.act.SkillActTimeout;
   import control.vibrate.VibrateControl;
   import data.GameData;
   import data.IDisplayData;
   import data.IroleData;
   import data.MonsterData;
   import data.PlayerData;
   import data.passData.PassData;
   import data.skill.SkillData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotXmlData;
   import debuge.DebugSkillAttactArea;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import net.protocol.fight.Send;
   import newFunc.thousandTower.ThousandTowerControl;
   import render.IRenderItem;
   import render.role.Monster;
   import render.role.Player;
   import render.sceneEffect.DoubleHitEffect;
   import ui.prompt.PromptControl;
   import utils.DateManage;
   import utils.HashMap;
   import utils.MoveUtils;
   
   public class SkillMeActControl implements ITween
   {
      
      private static var g_instance:SkillMeActControl;
      
      private static const DOUBLE_HIT_NUM:int = 0;
      
      private var m_isStop:Boolean;
      
      private var m_skillData:SkillData;
      
      public var keyCodeStiffAction:Boolean;
      
      public var currSegments:int;
      
      public var buffReleaseTempSkill:Boolean;
      
      public var tempSkillIdCombo:int;
      
      public var KeepDelayBuffKeyCode:int = 0;
      
      public var KeepDelayBuffKeyCodeTime:int = 0;
      
      private var notReleaseByKey:Array = [];
      
      private var notReleaseType:Array = [3,4];
      
      private var tri_skill_id:int = 0;
      
      private var nextSkillInfo:Array = [];
      
      private var otherPlay:IroleData = null;
      
      public function SkillMeActControl()
      {
         super();
         TweenControl.getInstance().addTween(this);
         if(g_instance)
         {
            throw Error("单列");
         }
      }
      
      public static function getInstance() : SkillMeActControl
      {
         if(g_instance == null)
         {
            g_instance = new SkillMeActControl();
         }
         return g_instance;
      }
      
      private static function compare(param1:int, param2:int) : int
      {
         return param1 - param2;
      }
      
      public function refresh(param1:int) : void
      {
         refreshActSkill();
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
      
      private function refreshActSkill() : void
      {
         if(m_skillData)
         {
            if(!checkIsJump())
            {
               castSkillFromServer(m_skillData);
               m_skillData = null;
            }
         }
      }
      
      private function checkIsJump() : Boolean
      {
         if(GameData.me.actID == 6 || GameData.me.actID == 5 || GameData.me.actID == 35)
         {
            return true;
         }
         if(GameData.me.h < 0 && (GameData.me.actID != 10 || GameData.me.actID != 11))
         {
            return true;
         }
         return false;
      }
      
      public function castSkillFromServer(param1:SkillData) : Boolean
      {
         var _loc2_:ISkillAct = null;
         if(param1.buffSkill == 1 && checkIsJump())
         {
            m_skillData = param1;
            return false;
         }
         if(param1.type == 17)
         {
            if(this.castMoveToBuffOtherSkillZ(param1,null) == false)
            {
               return false;
            }
         }
         if(param1.type == 15)
         {
            if(this.castMoveToBuffOtherSkill(param1,null) == false)
            {
               return false;
            }
         }
         _loc2_ = SkillActControl.getInstance().actSkill(param1,GameData.me);
         if(_loc2_)
         {
            listenSkillHitTest(_loc2_);
            _loc2_.act();
            return true;
         }
         return false;
      }
      
      private function checkPrevAction(param1:SkillData) : Boolean
      {
         if(param1.prevAction && param1.prevAction.length > 0)
         {
            return param1.prevAction.indexOf(GameData.me.actID) >= 0;
         }
         return true;
      }
      
      private function castKeyDownSkill(param1:Array, param2:int) : Boolean
      {
         var _loc10_:ISkillAct = null;
         var _loc8_:SkillData = null;
         var _loc3_:Date = null;
         var _loc7_:Number = NaN;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         _loc5_ = null;
         _loc6_ = 0;
         var _loc9_:SkillData = null;
         var _loc11_:IroleData = null;
         var _loc12_:int = 0;
         var _loc4_:SkillData = null;
         _loc9_ = null;
         _loc11_ = null;
         var _loc13_:SkillData = GameData.g_skillList.getSkill(param1[0]);
         if(_loc13_ && _loc13_.type == 9)
         {
            return castCopySkill(_loc13_);
         }
         if(param2 == KeyControl.gAttack_7Code)
         {
            if(GameData.me.m_curGMPSTate && !ThousandTowerControl.getInstance().checkThousandTowerIsPop() && RoomControl.getInstance().stateData.roomType != 181082)
            {
               _loc13_ = getCastSkillData(param1,param2);
            }
            else
            {
               if(!this.checkSkillReleaseDis())
               {
                  return false;
               }
               _loc13_ = GameData.g_tempSkillList.getSkill(param1[0]);
               if(_loc13_)
               {
                  if(!this.checkPrevAction(_loc13_))
                  {
                     return false;
                  }
               }
            }
         }
         else if(param2 == KeyControl.gAttack_8Code)
         {
            _loc13_ = GameData.g_tempSkillList.getSkill(param1[0]);
            if(_loc13_)
            {
               if(!this.checkPrevAction(_loc13_))
               {
                  return false;
               }
            }
         }
         else
         {
            _loc13_ = getCastSkillData(param1,param2);
         }
         GameData.g_MSStiffSKill = 0;
         if(!_loc13_)
         {
            return false;
         }
         if(!_loc13_.castByKey)
         {
            return false;
         }
         if(_loc13_.frontKeyCode && _loc13_.frontKeyCode.length > 0 && 14 == _loc13_.frontKeyCode[_loc13_.frontKeyCode.length - 1])
         {
            nextSkillInfo = [1,param2,_loc13_.id,_loc13_.frontKeyCode[0],_loc13_.frontKeyCode[1]];
         }
         else
         {
            nextSkillInfo = [];
         }
         if(_loc13_.boxid == 3 && param2 != 0 && GameData.me.soulID == 10102)
         {
            _loc8_ = GameData.g_skillList.getSkill(GameData.g_CopyCd1[2]);
            if(_loc8_ != null && KeyControl.last_active_skill_key != param2)
            {
               _loc3_ = new Date();
               _loc7_ = Number(GameData.g_CopyCd1[0]);
               if(_loc13_.isReleaseWhenHurt == 1)
               {
                  _loc7_ = Number(GameData.g_CopyCd1[1]);
               }
               _loc7_ = _loc7_ > 0 ? _loc7_ - _loc3_.getTime() : 0;
               _loc7_ = _loc7_ < 0 ? 0 : _loc7_;
               _loc8_.coolTime = _loc7_;
            }
            KeyControl.last_active_skill_key = param2;
         }
         if(_loc13_.type == 8)
         {
            return this.castMoveSkill(_loc13_,null,param2);
         }
         if(_loc13_.type == 15)
         {
            return this.castMoveToBuffOtherSkill(_loc13_,null,param2);
         }
         if(_loc13_.type == 17)
         {
            return this.castMoveToBuffOtherSkillZ(_loc13_,null,param2);
         }
         if(_loc13_.type == 14)
         {
            GameData.me.x = RoleBulletControl.getInstance().cachePositionX;
            GameData.me.y = RoleBulletControl.getInstance().cachePositionY;
            MessageControl.getInstance().sendMeMoveCMD(0);
         }
         if(isSkillAlowToCast(_loc13_))
         {
            _loc10_ = SkillActControl.getInstance().actSkill(_loc13_,GameData.me);
            listenSkillHitTest(_loc10_);
            KeepDelayBuffKeyCode = 0;
            KeepDelayBuffKeyCodeTime = 0;
            if(_loc13_.isKeepDelayBuff)
            {
               KeepDelayBuffKeyCode = param2;
               if(_loc13_.accumulateSkillAuto)
               {
                  KeepDelayBuffKeyCodeTime = _loc13_.hitDelay;
               }
            }
            GameData.g_ActKey = [];
            if(_loc13_.frontKeyCode && _loc13_.frontKeyCode[_loc13_.frontKeyCode.length - 1] == 6)
            {
               GameData.g_ActKey = _loc13_.frontKeyCode;
            }
            if(notReleaseType.indexOf(_loc13_.nextSkillCtrlType) == -1)
            {
               setSkillLockTimeNew(_loc13_,param2);
            }
            else
            {
               notReleaseByKey = _loc13_.nextSkillCtrl[0];
               if(_loc13_.nextSkillCtrlShoot.length > 0)
               {
                  _loc5_ = [];
                  _loc6_ = 0;
                  while(_loc6_ < _loc13_.nextSkillCtrlShoot.length)
                  {
                     _loc5_.push(_loc13_.nextSkillCtrlShoot[_loc6_]);
                     _loc6_++;
                  }
                  _loc5_.push(_loc13_.id);
                  GameData.g_nextSkillShoot.push(_loc5_);
               }
               if(_loc13_.nextSkillCtrlBuff.length > 0)
               {
                  _loc5_ = [];
                  _loc6_ = 0;
                  while(_loc6_ < _loc13_.nextSkillCtrlBuff.length)
                  {
                     _loc5_.push(Number(_loc13_.nextSkillCtrlBuff[_loc6_]));
                     _loc6_++;
                  }
                  _loc5_.push(_loc13_.id);
                  GameData.g_nextSkillBuff.push(_loc5_);
               }
            }
            if(_loc13_.id == GameData.g_ActKey[2])
            {
               _loc9_ = GameData.g_skillList.getSkill(param1[0]);
               _loc11_ = GameData.me;
               DataSkillControl.changeSkillCoolDown(_loc11_,_loc9_,true);
            }
            if(GameData.g_ActKeyList2.length > 0 && GameData.g_ActKeyList2.indexOf(_loc13_.id) >= 0)
            {
               _loc12_ = 0;
               if(tri_skill_id > 0)
               {
                  _loc4_ = GameData.g_skillList.getSkill(tri_skill_id);
                  _loc12_ = int(_loc4_.cool);
               }
               _loc9_ = GameData.g_skillList.getSkill(param1[0]);
               _loc11_ = GameData.me;
               DataSkillControl.changeSkillCoolDown(_loc11_,_loc9_,true,0,_loc12_);
            }
            return true;
         }
         return false;
      }
      
      public function setKeyNextSkill(param1:SkillData, param2:int = 0) : void
      {
         var _loc3_:Number = new Date().getTime();
         switch(param2 - 70)
         {
            case 0:
               GameData.g_KeyNextSkill[4] = [param1.id,_loc3_];
               break;
            case 3:
               GameData.g_KeyNextSkill[1] = [param1.id,_loc3_];
               break;
            case 6:
               GameData.g_KeyNextSkill[3] = [param1.id,_loc3_];
               break;
            case 9:
               GameData.g_KeyNextSkill[2] = [param1.id,_loc3_];
               break;
            case 15:
               GameData.g_KeyNextSkill[0] = [param1.id,_loc3_];
         }
      }
      
      public function clearKeyNextSkill(param1:*) : void
      {
         var _loc4_:int = 0;
         var _loc2_:SkillData = null;
         var _loc3_:int = -1;
         switch(param1)
         {
            case 85:
               _loc3_ = 0;
               break;
            case 73:
               _loc3_ = 1;
               break;
            case 79:
               _loc3_ = 2;
               break;
            case 76:
               _loc3_ = 3;
               break;
            case 70:
               _loc3_ = 4;
         }
         if(_loc3_ >= 0)
         {
            _loc4_ = int(GameData.g_KeyNextSkill[_loc3_][1]);
            _loc2_ = GameData.g_skillList.getSkill(_loc4_);
            if(_loc2_ != null)
            {
               _loc2_.lockTimeNew = 0;
            }
            GameData.g_KeyNextSkill[_loc3_] = [0,0];
         }
      }
      
      public function getKeyNextSkill(param1:int, param2:Array) : Array
      {
         var _loc4_:SkillData = null;
         var _loc5_:int = 0;
         var _loc3_:Number = 0;
         switch(param1 - 70)
         {
            case 0:
               _loc5_ = int(GameData.g_KeyNextSkill[4][0]);
               _loc3_ = Number(GameData.g_KeyNextSkill[4][1]);
               break;
            case 3:
               _loc5_ = int(GameData.g_KeyNextSkill[1][0]);
               _loc3_ = Number(GameData.g_KeyNextSkill[1][1]);
               break;
            case 6:
               _loc5_ = int(GameData.g_KeyNextSkill[3][0]);
               _loc3_ = Number(GameData.g_KeyNextSkill[3][1]);
               break;
            case 9:
               _loc5_ = int(GameData.g_KeyNextSkill[2][0]);
               _loc3_ = Number(GameData.g_KeyNextSkill[2][1]);
               break;
            case 15:
               _loc5_ = int(GameData.g_KeyNextSkill[0][0]);
               _loc3_ = Number(GameData.g_KeyNextSkill[0][1]);
         }
         if(_loc5_ > 0)
         {
            _loc4_ = GameData.g_skillList.getSkill(_loc5_);
            if(_loc4_ != null && _loc4_.nextSkillCtrlTime > 0)
            {
               if(new Date().getTime() - _loc3_ < _loc4_.nextSkillCtrlTime)
               {
                  if(notReleaseType.indexOf(_loc4_.nextSkillCtrlType) >= 0)
                  {
                     notReleaseByKey = [];
                  }
                  return _loc4_.nextSkillCtrl[0];
               }
            }
            return param2;
         }
         return param2;
      }
      
      public function getKeyNextSkillAct(param1:SkillData) : Array
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < param1.curSkillCtrlAct.length)
         {
            if(param1.curSkillCtrlAct[_loc3_].indexOf(GameData.me.actID) >= 0)
            {
               _loc2_ = param1.curSkillCtrlAct[_loc3_].length - 1;
               return [param1.curSkillCtrlAct[_loc3_][_loc2_]];
            }
            _loc3_++;
         }
         return null;
      }
      
      public function releaseSkill(param1:SkillData) : void
      {
         var _loc2_:ISkillAct = null;
         if(isSkillAlowToCast(param1))
         {
            _loc2_ = SkillActControl.getInstance().actSkill(param1,GameData.me);
            listenSkillHitTest(_loc2_);
         }
      }
      
      private function castCopySkill(param1:SkillData) : Boolean
      {
         if(!isSkillAlowToCast(param1))
         {
            return false;
         }
         var _loc3_:Array = getSkillArrByKeyCode(KeyControl.last_active_skill_key,false);
         if(!_loc3_)
         {
            PromptControl.getInstance().autoDestroyText("<font color=\'#ff0000\'>当前技能没有效果</font>");
            VibrateControl.getInstance().addVibrateByCFGID(GameData.g_id,GameData.me,-1,0);
            return false;
         }
         KeyControl.copy_skill_id = _loc3_[0];
         var _loc4_:SkillData = getCastSkillData(_loc3_);
         if(!_loc4_)
         {
            return false;
         }
         _loc4_.sendCastSkillId = param1.id;
         var _loc2_:ISkillAct = SkillActControl.getInstance().actSkill(_loc4_,GameData.me);
         listenSkillHitTest(_loc2_);
         return true;
      }
      
      private function castMoveSkill(param1:SkillData, param2:Point = null, param3:int = 0) : Boolean
      {
         var _loc4_:Array = null;
         var _loc5_:SkillData = null;
         var _loc7_:ISkillAct = null;
         var _loc6_:ISkillAct = null;
         if(param1.type != 8 && param1.type != 14)
         {
            return false;
         }
         if(isSkillAlowToCast(param1))
         {
            _loc4_ = [3,9,13];
            if(param1.frontKeyCode && _loc4_.indexOf(param1.frontKeyCode[param1.frontKeyCode.length - 1]) >= 0 && param1.newPos)
            {
               RoleBulletControl.getInstance().removeBulletByShootId(GameData.me.id,param1.frontKeyCode[0]);
               param2 = param1.newPos;
               param2.x = MapGridControl.getInstance().mapBoardCheckX(GameData.me.x,GameData.me.y,param2.x,param2.y);
               param2.y = MapGridControl.getInstance().mapBoardCheckY(GameData.me.x,GameData.me.y,param2.x,param2.y);
            }
            else if(!param2)
            {
               _loc5_ = GameData.g_skillList.getSkill(param1.prevSkill[0]);
               if(!_loc5_)
               {
                  return false;
               }
               _loc7_ = SkillActControl.getInstance().getBulletByList(_loc5_.skillItemid);
               if(_loc7_)
               {
                  param2 = new Point(_loc7_.bulletData.x,_loc7_.bulletData.y - _loc7_.bulletData.rangeY / 2);
               }
            }
            if(!param2)
            {
               return false;
            }
            param1.newPos = param2;
            _loc6_ = SkillActControl.getInstance().actSkill(param1,GameData.me);
            listenSkillHitTest(_loc6_);
            if(param3 > 0)
            {
               this.setSkillLockTimeNew(param1,param3);
            }
            return true;
         }
         return false;
      }
      
      public function castCurMoveSkill(param1:Point) : Boolean
      {
         var _loc3_:Array = null;
         var _loc2_:SkillData = null;
         if(GameData.me.curSkillID != 0)
         {
            _loc3_ = GameData.g_skillKeyBox.getValue(GameData.me.curSkillGroup);
            _loc2_ = getCastSkillData(_loc3_);
            GameData.g_MSStiffSKill = 0;
            if(!_loc2_)
            {
               return false;
            }
            if(_loc2_.type == 8)
            {
               return this.castMoveSkill(_loc2_,param1);
            }
            MessageControl.getInstance().sendMeMoveCMD(0);
            listenSkillHitTest(SkillActControl.getInstance().actSkill(_loc2_,GameData.me));
            return true;
         }
         return false;
      }
      
      public function onKeyDownToCanelSkill(param1:int) : void
      {
         var _loc2_:ISkillAct = null;
         var _loc3_:int = MoveUtils.getDir();
         if(_loc3_ != 0)
         {
            _loc2_ = SkillActControl.getInstance().getActSkill(GameData.g_id);
            if(_loc2_ && _loc2_.cancel())
            {
               MessageControl.getInstance().sendSkillCancel(GameData.me,_loc2_.skillData);
               SkillActControl.getInstance().killSkillWhenJumpDownComplete(GameData.me);
               VibrateControl.getInstance().removeVibrateByOwnerID(GameData.me.id);
            }
         }
      }
      
      public function actNextSkill(param1:int, param2:Number = 0, param3:Boolean = false) : void
      {
         var _loc5_:ISkillAct = null;
         var _loc6_:Point = null;
         var _loc4_:int = 0;
         var _loc7_:SkillData = GameData.g_skillList.getSkill(param1);
         if(param3)
         {
            if(!releaseCheckBuff(_loc7_))
            {
               return;
            }
         }
         if(_loc7_ && this.isSkillAlowToCast(_loc7_))
         {
            if(_loc7_.type != 8)
            {
               checkFrontKeySkill(_loc7_,0,[_loc7_.id]);
               _loc5_ = SkillActControl.getInstance().actSkill(_loc7_,GameData.me,true);
               listenSkillHitTest(_loc5_);
            }
            else
            {
               _loc6_ = _loc7_.getPoint(new Point(GameData.me.x,GameData.me.y),GameData.me.panelDir,param2);
               this.castMoveSkill(_loc7_,_loc6_);
            }
            _loc4_ = this.getSkillKeyCode(_loc7_);
            if(_loc4_ > 0 && notReleaseType.indexOf(_loc7_.nextSkillCtrlType) == -1)
            {
               this.setSkillLockTimeNew(_loc7_,_loc4_);
            }
         }
      }
      
      public function setSkillLockTimeNewFromOther(param1:SkillData) : void
      {
         var _loc2_:SkillData = GameData.g_skillList.getSkill(param1.id);
         var _loc3_:int = this.getSkillKeyCode(_loc2_);
         if(_loc3_ > 0)
         {
            this.setSkillLockTimeNew(param1,_loc3_);
         }
      }
      
      public function getSkillKeyCode(param1:SkillData) : int
      {
         if(param1.group == KeyControl.gAttack_boxid)
         {
            return KeyControl.gAttack_Code;
         }
         if(param1.group == KeyControl.gAttack_1Box)
         {
            return KeyControl.gAttack_1Code;
         }
         if(param1.group == KeyControl.gAttack_2Box)
         {
            return KeyControl.gAttack_2Code;
         }
         if(param1.group == KeyControl.gAttack_3Box)
         {
            return KeyControl.gAttack_3Code;
         }
         if(param1.group == KeyControl.gAttack_4Box)
         {
            return KeyControl.gAttack_4Code;
         }
         return 0;
      }
      
      private function setSkillLockTimeNew(param1:SkillData, param2:int) : void
      {
         clearKeyNextSkill(param2);
         var _loc4_:* = param1.firstSkill;
         if(param1.orFirstSkillId > 0)
         {
            _loc4_ = param1.orFirstSkillId;
         }
         var _loc3_:SkillData = GameData.g_skillList.getSkill(_loc4_);
         if(_loc3_ != null && param1.boxid != 11)
         {
            _loc3_.lockTimeNew = 0;
         }
         if(param1.nextSkillCtrl && param1.nextSkillCtrl.length > 0 && _loc3_ != null)
         {
            if(param2 <= 0)
            {
               param2 = this.getSkillKeyCode(param1);
            }
            setKeyNextSkill(param1,param2);
            _loc3_.lockTimeNew = param1.nextSkillCtrlTime;
            _loc3_.nextSkillCtrlTime = param1.nextSkillCtrlTime;
            _loc3_.nextSkillCtrlBuffSelf = param1.nextSkillCtrlBuffSelf;
         }
      }
      
      private function listenSkillHitTest(param1:ISkillAct) : void
      {
         if(param1)
         {
            param1.addEventListener("startHistest",onStartHittest);
         }
      }
      
      public function removeSkillActHitTestListener(param1:ISkillAct) : void
      {
         if(param1)
         {
            param1.removeEventListener("startHistest",this.onStartHittest);
         }
      }
      
      private function onStartHittest(param1:SkillEvent) : void
      {
         var _loc2_:ISkillAct = param1.target as ISkillAct;
         _loc2_.removeEventListener("startHistest",onStartHittest);
         startHitTest(GameData.me,_loc2_.skillData);
      }
      
      private function startHitTest(param1:IroleData, param2:SkillData) : void
      {
         SkillHitTestControl.getInstance().skillHitTestNow(param1,param2);
         DebugSkillAttactArea.getInstance().drawSkillHitTest(param2,param1);
      }
      
      private function castKeyUpSkill(param1:Array) : void
      {
         if(GameData.me == null)
         {
            return;
         }
         if(param1 == null)
         {
            return;
         }
         var _loc2_:int = int(param1[0]);
         if(actCopySkill(_loc2_))
         {
            return;
         }
         var _loc3_:ISkillAct = SkillActControl.getInstance().getActSkill(GameData.me.id);
         if(_loc3_ && _loc3_.skillData.id == _loc2_ && (_loc3_ is SkillActAccumulate || _loc3_ is SkillActTimeout))
         {
            _loc3_.act();
         }
         if((GameData.me.soulID == 10203 || GameData.me.soulID == 10181 || GameData.me.soulID == 10205 || GameData.me.soulID == 10207 || GameData.me.soulID == 10190 || GameData.me.soulID == 10209 || GameData.me.soulID == 10402 || GameData.me.soulID == 10311 || GameData.me.soulID == 10503 || GameData.me.soulID == 10217) && (_loc3_ && (_loc3_ is SkillActAccumulate || _loc3_ is SkillActTimeout)))
         {
            if(_loc3_.skillData)
            {
               _loc3_.act();
            }
         }
      }
      
      private function actCopySkill(param1:int) : Boolean
      {
         var _loc2_:SkillData = GameData.g_skillAll.getSkill(param1);
         if(_loc2_.type == 9)
         {
            onKeyUpToCastSkill(KeyControl.last_active_skill_key);
            return true;
         }
         return false;
      }
      
      public function stop() : void
      {
         m_isStop = true;
      }
      
      public function resume() : void
      {
         m_isStop = false;
      }
      
      public function clear() : void
      {
         if(GameData.me)
         {
            GameData.me.curSkillID = 0;
         }
      }
      
      private function contains(param1:Array, param2:Number) : Boolean
      {
         var _loc3_:int = 0;
         while(_loc3_ < param1.length)
         {
            if(Number(param1[_loc3_]) == param2)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      private function isSkillAlowToCast(param1:SkillData) : Boolean
      {
         var _loc3_:Array = null;
         if(param1 == null)
         {
            return false;
         }
         var _loc2_:IRenderItem = RolePlayerControl.getInstance().getPlayer(GameData.me.id);
         var _loc5_:PlayerData = GameData.me;
         if(_loc5_.buffContainer)
         {
            if(_loc5_.buffContainer.blockCastSkill(param1.id) && !this.checkInBuffStateCanUse(param1) && !this.buffReleaseTempSkill)
            {
               return false;
            }
         }
         if(staticCFG.GameArea == 1)
         {
            return false;
         }
         if(MapControl.getInstance().mapData.isParkourInstance)
         {
            return false;
         }
         if(param1.id == 211406014)
         {
            return false;
         }
         if(param1.type != 10 && (param1.firstSkill < 20720500 || param1.firstSkill > 20720510))
         {
            if(param1.coolTime > 0)
            {
               PromptControl.getInstance().autoDestroyText("<font color=\'#ff0000\'>冷却时间未到</font>");
               VibrateControl.getInstance().addVibrateByCFGID(_loc5_.id,_loc5_,-1,0);
               return false;
            }
         }
         if(_loc5_.buffContainer)
         {
            _loc3_ = _loc5_.buffContainer.skillLessCost;
         }
         else
         {
            _loc3_ = [];
         }
         var _loc4_:Number = 1;
         if(param1.consumeType == 1)
         {
            if(_loc3_[2] != null)
            {
               _loc4_ = Number(_loc3_[2]);
            }
            if(_loc5_.iCurAMP - Math.ceil(param1.consumeMP * _loc4_) < 0)
            {
               PromptControl.getInstance().autoDestroyText("<font color=\'#ff0000\'>怒气值不足</font>");
               return false;
            }
         }
         else if(param1.consumeType == 3)
         {
            if(_loc5_.curCMP - param1.consumeMP < 0)
            {
               if(!LoadingConf.g_releaseVer)
               {
                  PromptControl.getInstance().autoDestroyText("<font color=\'#ff0000\'>斧灵不足</font>");
               }
               return false;
            }
         }
         else if(param1.consumeType == 5)
         {
            if(_loc5_.iCurSPV - param1.consumeMP < 0)
            {
               if(!LoadingConf.g_releaseVer)
               {
                  PromptControl.getInstance().autoDestroyText("<font color=\'#ff0000\'>能量不足</font>");
               }
               return false;
            }
         }
         else if(param1.consumeType == 7)
         {
            if(_loc5_.HP - Math.ceil(param1.consumeMP / 10000 * _loc5_.maxHP) < 0)
            {
               if(!LoadingConf.g_releaseVer)
               {
                  PromptControl.getInstance().autoDestroyText("<font color=\'#ff0000\'>血量不足</font>");
               }
               return false;
            }
         }
         else if(param1.consumeType == 8)
         {
            if(_loc5_.curEMP - Math.ceil(param1.consumeMP) < 0)
            {
               PromptControl.getInstance().autoDestroyText("<font color=\'#ff0000\'>豪气不足</font>");
               return false;
            }
         }
         else if(param1.consumeType == 9)
         {
            if(_loc5_.curGMP - Math.ceil(param1.consumeMP) < 0)
            {
               PromptControl.getInstance().autoDestroyText("<font color=\'#ff0000\'>无双值不足</font>");
               return false;
            }
         }
         else
         {
            if(_loc3_[0] != null)
            {
               _loc4_ = Number(_loc3_[0]);
            }
            if(new Date().getTime() - GameData.g_preMp[1] > 500)
            {
               GameData.g_preMp = [0,0];
            }
            if(param1.consumeMP > 0 && _loc5_.MP - (Math.ceil(param1.consumeMP * _loc4_) + GameData.g_preMp[0]) < 0)
            {
               if(KeyControl.tage)
               {
                  KeyControl.tage = false;
                  KeyControl.nowKeyKeep();
               }
               this.showMessage(_loc5_,param1,"MP不足");
               return false;
            }
            if(param1.extraConsume.length > 0)
            {
               switch(param1.extraConsume[0])
               {
                  case 1:
                     if(_loc5_.arrowCount < param1.extraConsume[1])
                     {
                        this.showMessage(_loc5_,param1,"箭矢不足");
                        return false;
                     }
                     break;
                  case 2:
                     if(_loc5_.HP / _loc5_.maxHP < param1.extraConsume[1])
                     {
                        this.showMessage(_loc5_,param1,"血量不足");
                        return false;
                     }
               }
            }
            GameData.g_preMp[0] = Math.ceil(param1.consumeMP * _loc4_);
            GameData.g_preMp[1] = new Date().getTime();
         }
         return true;
      }
      
      private function showMessage(param1:PlayerData, param2:SkillData, param3:String) : void
      {
         PromptControl.getInstance().autoDestroyText("<font color=\'#ff0000\'>" + param3 + "</font>");
         VibrateControl.getInstance().addVibrateByCFGID(param1.id,param1,-1,0);
         if(param2.type == 10)
         {
            param1.actID = 1;
         }
      }
      
      private function checkMonsterExist(param1:Array) : Boolean
      {
         if(!param1 || param1.length == 0)
         {
            return false;
         }
         var _loc2_:Dictionary = GameData.g_monsterList.map.content;
         for each(var _loc3_:MonsterData in _loc2_)
         {
            if(param1.indexOf(_loc3_.classID) >= 0)
            {
               return true;
            }
         }
         return false;
      }
      
      private function checkFrontKeySkill(param1:SkillData, param2:int, param3:Array) : Array
      {
         var _loc14_:Boolean = false;
         var _loc15_:Point = null;
         var _loc7_:Array = null;
         _loc7_ = null;
         _loc14_ = false;
         _loc15_ = null;
         _loc7_ = null;
         _loc14_ = false;
         _loc15_ = null;
         _loc7_ = null;
         var _loc9_:int = 0;
         _loc15_ = null;
         var _loc4_:Array = null;
         var _loc13_:Array = null;
         _loc15_ = null;
         _loc4_ = null;
         _loc13_ = null;
         var _loc10_:Boolean = false;
         var _loc20_:Array = null;
         _loc15_ = null;
         _loc4_ = null;
         _loc13_ = null;
         _loc10_ = false;
         var _loc12_:int = 0;
         var _loc6_:Array = null;
         var _loc5_:Boolean = false;
         _loc15_ = null;
         _loc4_ = null;
         _loc13_ = null;
         _loc10_ = false;
         _loc12_ = 0;
         _loc6_ = null;
         _loc5_ = false;
         var _loc17_:int = 0;
         var _loc8_:int = 0;
         var _loc11_:Player = null;
         var _loc18_:SkillData = null;
         var _loc19_:SkillData = null;
         var _loc16_:Boolean = false;
         if(param1.frontKeyCode && param1.frontKeyCode.length > 0)
         {
            param2 = int(param1.frontKeyCode[0]);
            switch(param1.frontKeyCode[param1.frontKeyCode.length - 1])
            {
               case 0:
                  if(KeyControl.state[param2])
                  {
                     _loc16_ = true;
                  }
                  break;
               case 1:
                  if(!KeyControl.state[param2])
                  {
                     _loc16_ = true;
                  }
                  break;
               case 3:
                  _loc14_ = false;
                  _loc15_ = new Point();
                  if(KeyControl.state[65])
                  {
                     _loc7_ = RoleBulletControl.getInstance().checkShootExitOrient(param2,1);
                     if(_loc7_[0] == 0)
                     {
                        _loc15_.x = _loc7_[1];
                        _loc15_.y = _loc7_[2];
                        _loc14_ = true;
                     }
                  }
                  if(!_loc14_ && KeyControl.state[68])
                  {
                     _loc7_ = RoleBulletControl.getInstance().checkShootExitOrient(param2,-1);
                     if(_loc7_[0] == 0)
                     {
                        _loc15_.x = _loc7_[1];
                        _loc15_.y = _loc7_[2];
                        _loc14_ = true;
                     }
                  }
                  if(!_loc14_)
                  {
                     _loc16_ = true;
                  }
                  else
                  {
                     param1.newPos = _loc15_;
                  }
                  break;
               case 9:
                  _loc14_ = false;
                  _loc15_ = new Point();
                  _loc7_ = RoleBulletControl.getInstance().checkShootExitOrient(param2,0);
                  if(_loc7_[0] == 0)
                  {
                     _loc15_.x = _loc7_[1];
                     _loc15_.y = _loc7_[2];
                     _loc14_ = true;
                  }
                  if(!_loc14_)
                  {
                     _loc16_ = true;
                  }
                  else
                  {
                     param1.newPos = _loc15_;
                     GameData.me.panelDir = _loc7_[3];
                  }
                  break;
               case 13:
                  _loc14_ = false;
                  _loc15_ = new Point();
                  _loc7_ = RoleBulletControl.getInstance().checkShootExitOrient(param2,0);
                  if(_loc7_[0] == 0)
                  {
                     _loc9_ = 1;
                     if(_loc7_[3] < 0)
                     {
                        _loc9_ = -1;
                     }
                     _loc15_.x = _loc7_[1] + param1.frontKeyCode[1] * _loc9_;
                     _loc15_.y = _loc7_[2] - param1.frontKeyCode[2];
                     _loc14_ = true;
                  }
                  if(!_loc14_)
                  {
                     _loc16_ = true;
                  }
                  else
                  {
                     param1.newPos = _loc15_;
                     GameData.me.panelDir = _loc7_[3];
                  }
                  break;
               case 4:
               case 8:
                  if(!(KeyControl.state[65] || KeyControl.state[68]))
                  {
                     _loc16_ = true;
                  }
                  else
                  {
                     GameData.me.panelDir = 1;
                     if(KeyControl.state[65])
                     {
                        GameData.me.panelDir = -1;
                     }
                  }
                  break;
               case 5:
                  if(!KeyControl.state[param2])
                  {
                     _loc16_ = true;
                  }
                  break;
               case 7:
                  if(param2 != 7 && !KeyControl.state[param2])
                  {
                     _loc16_ = true;
                  }
                  else
                  {
                     _loc15_ = new Point();
                     _loc4_ = param1.attackMoveLens[0];
                     _loc13_ = this.getDirRLUD();
                     if(_loc13_[0] != 0 || _loc13_[1] != 0)
                     {
                        _loc15_.x = GameData.me.x + _loc13_[0] * _loc4_[0];
                        _loc15_.y = GameData.me.y + _loc13_[1] * _loc4_[1];
                        if(_loc13_[0] != 0)
                        {
                           GameData.me.panelDir = _loc13_[0];
                        }
                        param1.newPos = _loc15_;
                     }
                     else
                     {
                        _loc15_.x = GameData.me.x + _loc4_[0] * GameData.me.panelDir;
                        _loc15_.y = GameData.me.y;
                        param1.newPos = _loc15_;
                     }
                  }
                  break;
               case 11:
                  _loc15_ = new Point();
                  _loc4_ = param1.attackMoveLens[0];
                  _loc13_ = this.getDirRLUD();
                  if(_loc13_[0] != 0 || _loc13_[1] != 0)
                  {
                     _loc15_.x = GameData.me.x + _loc13_[0] * _loc4_[0];
                     _loc15_.y = GameData.me.y + _loc13_[1] * _loc4_[1];
                     param1.newPos = _loc15_;
                  }
                  else
                  {
                     _loc15_.x = GameData.me.x + _loc4_[0] * -GameData.me.panelDir;
                     _loc15_.y = GameData.me.y;
                     param1.newPos = _loc15_;
                  }
                  break;
               case 15:
                  _loc10_ = true;
                  _loc20_ = param1.frontKeyCode[0];
                  i = 0;
                  while(i < _loc20_.length)
                  {
                     if(KeyControl.state[_loc20_[i]])
                     {
                        _loc10_ = false;
                        break;
                     }
                     i = Number(i) + 1;
                  }
                  if(!_loc10_)
                  {
                     _loc16_ = true;
                  }
                  else
                  {
                     _loc15_ = new Point();
                     _loc4_ = param1.attackMoveLens[0];
                     _loc13_ = this.getDirRLUD();
                     if(_loc13_[0] != 0 || _loc13_[1] != 0)
                     {
                        _loc15_.x = GameData.me.x + _loc13_[0] * _loc4_[0];
                        _loc15_.y = GameData.me.y + _loc13_[1] * _loc4_[1];
                        if(_loc13_[0] != 0)
                        {
                           GameData.me.panelDir = _loc13_[0];
                        }
                        param1.newPos = _loc15_;
                     }
                     else
                     {
                        _loc15_.x = GameData.me.x + _loc4_[0] * GameData.me.panelDir;
                        _loc15_.y = GameData.me.y;
                        param1.newPos = _loc15_;
                     }
                  }
                  break;
               case 12:
                  _loc10_ = false;
                  _loc12_ = int(param1.frontKeyCode.length);
                  i = 0;
                  while(i < _loc12_ - 1)
                  {
                     _loc6_ = param1.frontKeyCode[i];
                     _loc5_ = true;
                     j = 0;
                     while(j < _loc6_.length)
                     {
                        if(!KeyControl.state[_loc6_[j]])
                        {
                           _loc5_ = false;
                           break;
                        }
                        j = Number(j) + 1;
                     }
                     if(_loc5_)
                     {
                        _loc10_ = true;
                        break;
                     }
                     i = Number(i) + 1;
                  }
                  if(_loc10_)
                  {
                     _loc15_ = new Point();
                     _loc4_ = param1.attackMoveLens[0];
                     _loc13_ = this.getDirRLUD();
                     if(_loc13_[0] != 0 || _loc13_[1] != 0)
                     {
                        _loc15_.x = GameData.me.x + _loc13_[0] * _loc4_[0];
                        _loc15_.y = GameData.me.y + _loc13_[1] * _loc4_[1];
                        if(_loc13_[0] != 0)
                        {
                           GameData.me.panelDir = _loc13_[0];
                        }
                        param1.newPos = _loc15_;
                     }
                     else
                     {
                        _loc15_.x = GameData.me.x + _loc4_[0] * GameData.me.panelDir;
                        _loc15_.y = GameData.me.y;
                        param1.newPos = _loc15_;
                     }
                  }
                  else
                  {
                     _loc16_ = true;
                  }
                  break;
               case 15:
                  _loc10_ = false;
                  _loc12_ = int(param1.frontKeyCode.length);
                  i = 0;
                  while(i < _loc12_ - 1)
                  {
                     _loc6_ = param1.frontKeyCode[i];
                     _loc5_ = true;
                     j = 0;
                     while(j < _loc6_.length)
                     {
                        if(!KeyControl.state[_loc6_[j]])
                        {
                           _loc5_ = false;
                           break;
                        }
                        j = Number(j) + 1;
                     }
                     if(_loc5_)
                     {
                        _loc10_ = true;
                        break;
                     }
                     i = Number(i) + 1;
                  }
                  if(!_loc10_)
                  {
                     _loc16_ = true;
                  }
                  break;
               case 10:
                  _loc17_ = int(param1.frontKeyCode[0]);
                  _loc8_ = int(param1.frontKeyCode[1]);
                  _loc11_ = RolePlayerControl.getInstance().getPlayer(GameData.me.id) as Player;
                  _loc18_ = GameData.g_skillList.getSkill(param3[0]);
                  if(_loc18_ && _loc18_.coolTime > 100)
                  {
                     _loc16_ = true;
                  }
                  if(GameData.me.actID == _loc17_ && _loc11_.checkDSkillFrameBefore(_loc8_))
                  {
                     _loc19_ = GameData.g_skillList.getSkill(param1.frontKeyCode[2]);
                     if(_loc19_ && _loc19_.coolTime <= 0)
                     {
                        tri_skill_id = param1.id;
                        param1 = _loc19_;
                     }
                     else
                     {
                        _loc16_ = true;
                     }
                  }
                  else
                  {
                     _loc16_ = true;
                  }
            }
         }
         return [_loc16_,param1];
      }
      
      private function getCastSkillData(param1:Array, param2:int = 0) : SkillData
      {
         var _loc21_:SkillData = null;
         var _loc28_:SkillData = null;
         var _loc7_:Array = null;
         var _loc5_:SkillData = null;
         var _loc15_:Array = null;
         var _loc26_:Array = null;
         var _loc19_:int = 0;
         var _loc22_:int = 0;
         var _loc14_:int = 0;
         var _loc13_:SkillData = null;
         var _loc16_:Array = null;
         var _loc25_:Array = null;
         var _loc20_:Boolean = false;
         _loc19_ = 0;
         var _loc18_:Array = null;
         _loc13_ = null;
         _loc16_ = null;
         _loc19_ = 0;
         var _loc23_:Player = null;
         _loc13_ = null;
         _loc19_ = 0;
         var _loc3_:SkillData = null;
         _loc19_ = 0;
         var _loc6_:SkillData = null;
         var _loc10_:int = 0;
         var _loc12_:Boolean = false;
         _loc22_ = 0;
         _loc23_ = null;
         var _loc9_:Array = null;
         var _loc17_:Array = null;
         var _loc24_:int = 0;
         _loc6_ = null;
         var _loc11_:Number = NaN;
         var _loc4_:ISkillAct = null;
         _loc9_ = null;
         _loc6_ = null;
         if(param1 == null)
         {
            return null;
         }
         var _loc27_:Array = param1;
         var _loc8_:SkillData = GameData.g_skillList.getSkill(param1[0]);
         if(_loc8_ != null && _loc8_.curSkillCtrlAct && _loc8_.curSkillCtrlAct.length > 0)
         {
            _loc7_ = getKeyNextSkillAct(_loc8_);
         }
         if(_loc7_ != null)
         {
            param1 = _loc7_;
         }
         else
         {
            _loc15_ = [];
            _loc26_ = [];
            _loc19_ = 0;
            while(_loc19_ < param1.length)
            {
               _loc5_ = GameData.g_skillList.getSkill(param1[_loc19_]);
               if(_loc5_.nextSkillCtrl && _loc5_.nextSkillCtrl.length > 0)
               {
                  _loc22_ = 0;
                  while(_loc22_ < _loc5_.nextSkillCtrl.length)
                  {
                     _loc26_.push(int(_loc5_.nextSkillCtrl[_loc22_]));
                     _loc22_++;
                  }
                  _loc15_.push(param1[_loc19_]);
               }
               else if(_loc26_.indexOf(param1[_loc19_]) < 0)
               {
                  _loc15_.push(param1[_loc19_]);
               }
               _loc19_++;
            }
            if(_loc26_.length > 0)
            {
               _loc22_ = 0;
               while(_loc22_ < _loc26_.length)
               {
                  _loc14_ = _loc15_.indexOf(_loc26_[_loc22_]);
                  if(_loc14_ >= 0)
                  {
                     _loc15_.splice(_loc14_,1);
                  }
                  _loc22_++;
               }
            }
            param1 = getKeyNextSkill(param2,_loc15_);
         }
         if(GameData.me.soulID == 10404 && Math.floor(param1[0] / 10) == 2160030)
         {
            param1.sort(compare);
         }
         if(GameData.me.soulID == 10405 && Math.floor(param1[0] / 10) == 2161140)
         {
            param1.sort(compare);
         }
         if(GameData.g_MSStiffSKill > 0)
         {
            param1 = [GameData.g_MSStiffSKill];
         }
         if(GameData.me.soulID == 10207 || GameData.me.soulID == 10504)
         {
            param1.sort(compare);
         }
         if(GameData.me.soulID > 10200 || GameData.me.soulID == 10103)
         {
            _loc16_ = [];
            _loc25_ = [130801055,130801056];
            _loc20_ = false;
            _loc19_ = 0;
            while(_loc19_ < param1.length)
            {
               if(_loc25_.indexOf(param1[_loc19_]) >= 0)
               {
                  _loc20_ = true;
               }
               else
               {
                  _loc13_ = GameData.g_skillList.getSkill(param1[_loc19_]);
                  if(_loc13_ != null)
                  {
                     _loc18_ = [1,3,5,7,8,10,12,15,100];
                     if(_loc13_.frontKeyCode && _loc13_.frontKeyCode.length > 0 && _loc18_.indexOf(_loc13_.frontKeyCode[_loc13_.frontKeyCode.length - 1]) >= 0)
                     {
                        _loc16_.unshift(param1[_loc19_]);
                     }
                     else if(GameData.me.soulID == 10404 && _loc13_.boxid == 11)
                     {
                        _loc16_.unshift(param1[_loc19_]);
                     }
                     else if(notReleaseByKey.indexOf(param1[_loc19_]) < 0)
                     {
                        _loc16_.push(param1[_loc19_]);
                     }
                  }
               }
               _loc19_++;
            }
            if(_loc20_)
            {
               _loc19_ = 0;
               while(_loc19_ < _loc25_.length)
               {
                  _loc16_.unshift(_loc25_[_loc19_]);
                  _loc19_++;
               }
            }
            param1 = _loc16_;
         }
         if((GameData.me.soulID == 10307 || GameData.me.soulID == 10309 || GameData.me.soulID == 10311) && param2 == 74)
         {
            _loc16_ = [];
            _loc19_ = 0;
            while(_loc19_ < param1.length)
            {
               _loc13_ = GameData.g_skillList.getSkill(param1[_loc19_]);
               if(_loc13_.boxid != 1)
               {
                  _loc16_.unshift(param1[_loc19_]);
               }
               else
               {
                  _loc16_.push(param1[_loc19_]);
               }
               _loc19_++;
            }
            param1 = _loc16_;
         }
         if(GameData.g_ActKey.length > 0 && (param2 == 73 || param2 == 79))
         {
            _loc23_ = RolePlayerControl.getInstance().getPlayer(GameData.me.id) as Player;
            if(GameData.me.actID == GameData.g_ActKey[0])
            {
               if(_loc23_.checkDSkillFrameBefore(GameData.g_ActKey[1]))
               {
                  _loc13_ = GameData.g_skillList.getSkill(int(param1[0]));
                  if(GameData.me.buffSoulId > 0)
                  {
                     _loc19_ = 1;
                     while(_loc19_ < param1.length)
                     {
                        _loc3_ = GameData.g_skillList.getSkill(param1[_loc19_]);
                        if(_loc3_ != null && _loc3_.onlyUseInShapeChanged & _loc3_.id < 100000000)
                        {
                           _loc13_ = _loc3_;
                           break;
                        }
                        _loc19_++;
                     }
                  }
                  if(_loc13_ != null && _loc13_.coolTime > 0)
                  {
                     return null;
                  }
                  param1 = [GameData.g_ActKey[2]];
               }
               else if(!checkStiffBuff(param2,1))
               {
                  return null;
               }
            }
         }
         if(nextSkillInfo && nextSkillInfo[0] == 1 && param2 == nextSkillInfo[1] && GameData.me.curSkillID == nextSkillInfo[2])
         {
            if(KeyControl.state[nextSkillInfo[4]])
            {
               param1 = [nextSkillInfo[3]];
            }
         }
         trace("校验技能组",param1);
         _loc19_ = 0;
         for(; _loc19_ < param1.length; _loc19_++)
         {
            trace("校验技能i ",param1[_loc19_]);
            if(!(GameData.g_ActKey[2] == param1[_loc19_] && param2 == 85))
            {
               if(!(GameData.g_ActKeyList2.length > 0 && GameData.g_ActKeyList2.indexOf(param1[_loc19_]) >= 0 && param2 == 85))
               {
                  _loc28_ = GameData.g_skillList.getSkill(param1[_loc19_]);
                  if(!(GameData.me.soulID == 10313 && _loc28_.type == 2))
                  {
                     if(!(_loc28_.id == 266001043 && this.tempSkillIdCombo != 26600104))
                     {
                        if(!(_loc28_.id == 266001044 && this.tempSkillIdCombo != 266001042))
                        {
                           if(!(_loc28_.id == 266001042 && _loc28_.coolTime > 0 && _loc28_.id == this.tempSkillIdCombo))
                           {
                              if(!(_loc28_.onlyUseInNormal && GameData.me.buffSoulId > 0))
                              {
                                 if(!(_loc28_.onlyUseInShapeChanged && GameData.me.buffSoulId == 0))
                                 {
                                    if(!(_loc28_.cooldownUseNext && _loc28_.coolTime > 0))
                                    {
                                       if(_loc28_.getType() != 3)
                                       {
                                          if(!(_loc28_.limitByMonster && !this.checkMonsterExist(_loc28_.spawnMonsters)))
                                          {
                                             if(!(_loc28_.autoCast == 1 && GameData.me.curSkillID == 211906012))
                                             {
                                                if(!(_loc28_.boxid == 8 && _loc28_.comboPrevSkill.length == 0 && !this.checkHSkillCanAttack(_loc28_.id)))
                                                {
                                                   if(_loc28_.forbidenAction.indexOf(GameData.me.actID) < 0)
                                                   {
                                                      if(GameData.me.buffActId != 0)
                                                      {
                                                         if(_loc28_.prevAction.indexOf(GameData.me.buffActId) >= 0)
                                                         {
                                                            _loc21_ = _loc28_;
                                                            break;
                                                         }
                                                      }
                                                      else if(!(_loc28_.nextSkillCtrlType == 12 && param1.length != 1))
                                                      {
                                                         if(!(_loc28_.type == 15 && _loc28_.hasBuffId > 0 && checkOtherPlayerhasBuff(_loc28_.hasBuffId) == false))
                                                         {
                                                            if(_loc28_.isReleaseWhenHurt == 1 && HurtActControl.getInstance().isHurting(GameData.me))
                                                            {
                                                               if(!(_loc28_.buffCheck && _loc28_.buffCheck.length > 0))
                                                               {
                                                                  if(!(_loc28_.coolTime > 0 && _loc28_.lockTime && _loc28_.lockTime.length > 0))
                                                                  {
                                                                     if(_loc28_.comboPrevSkill && _loc28_.comboPrevSkill.length > 0)
                                                                     {
                                                                        _loc6_ = getSkillDataByLvl(_loc28_);
                                                                        if(_loc6_)
                                                                        {
                                                                           if(_loc6_.stopComBo || DateManage.getInstance().getTime().time - (_loc6_.completeTime + int(_loc28_.comboPrevSkill[1])) > 0)
                                                                           {
                                                                              continue;
                                                                           }
                                                                        }
                                                                     }
                                                                     _loc21_ = _loc28_;
                                                                     break;
                                                                  }
                                                                  continue;
                                                               }
                                                               if(this.releaseCheckBuff(_loc28_))
                                                               {
                                                                  _loc21_ = _loc28_;
                                                                  break;
                                                               }
                                                            }
                                                            if(_loc28_.canUseInGround && GameData.me.actID == 12 && GameData.me.h == 0)
                                                            {
                                                               _loc21_ = _loc28_;
                                                               break;
                                                            }
                                                            if(this.checkInBuffStateCanUse(_loc28_))
                                                            {
                                                               if(_loc28_.prevAction.indexOf(GameData.me.actID) >= 0 || _loc28_.buffStateUse && _loc28_.buffStateUse.length > 0)
                                                               {
                                                                  if(_loc28_.frontKeyCode && (_loc28_.frontKeyCode[0] == 4 || _loc28_.frontKeyCode[0] == 8))
                                                                  {
                                                                     if(!(KeyControl.state[65] || KeyControl.state[68]))
                                                                     {
                                                                        continue;
                                                                     }
                                                                     GameData.me.panelDir = 1;
                                                                     if(KeyControl.state[65])
                                                                     {
                                                                        GameData.me.panelDir = -1;
                                                                     }
                                                                  }
                                                                  _loc21_ = _loc28_;
                                                                  break;
                                                               }
                                                            }
                                                            if(_loc28_.buffCheck && _loc28_.buffCheck.length > 0)
                                                            {
                                                               if(!releaseCheckBuff(_loc28_))
                                                               {
                                                                  continue;
                                                               }
                                                            }
                                                            if(_loc28_.flyItemCheck && _loc28_.flyItemCheck.length > 0)
                                                            {
                                                               _loc10_ = int(_loc28_.flyItemCheck[_loc28_.flyItemCheck.length - 1]);
                                                               _loc12_ = false;
                                                               if(_loc10_ <= 1)
                                                               {
                                                                  _loc22_ = 0;
                                                                  while(_loc22_ < _loc28_.flyItemCheck.length - 1)
                                                                  {
                                                                     if(RoleBulletControl.getInstance().checkShootExit(_loc28_.flyItemCheck[_loc22_]))
                                                                     {
                                                                        _loc12_ = true;
                                                                        break;
                                                                     }
                                                                     _loc22_++;
                                                                  }
                                                               }
                                                               else if(_loc10_ <= 3)
                                                               {
                                                                  _loc23_ = RolePlayerControl.getInstance().getPlayer(GameData.me.id) as Player;
                                                                  if(_loc23_.checkCurActionDataFrame(_loc28_.flyItemCheck[0],_loc28_.flyItemCheck[1]))
                                                                  {
                                                                     continue;
                                                                  }
                                                               }
                                                               if(_loc10_ == 0 && _loc12_ || _loc10_ == 1 && !_loc12_)
                                                               {
                                                                  continue;
                                                               }
                                                            }
                                                            if(_loc28_.prevAction.indexOf(GameData.me.actID) >= 0)
                                                            {
                                                               if(_loc28_.coolTime > 0)
                                                               {
                                                                  if(_loc28_.lockTime && _loc28_.lockTime.length > 0)
                                                                  {
                                                                     if(DateManage.getInstance().getTime().time - (_loc28_.completeTime + int(_loc28_.lockTime[SkillActControl.getInstance().comboSkillIndex - 1])) <= 0)
                                                                     {
                                                                        continue;
                                                                     }
                                                                     if(_loc28_.id == 26600104 && _loc28_.id != this.tempSkillIdCombo)
                                                                     {
                                                                        continue;
                                                                     }
                                                                  }
                                                                  if(GameData.me.soulID == 10306 || GameData.me.soulID == 10404)
                                                                  {
                                                                     continue;
                                                                  }
                                                               }
                                                               _loc9_ = checkFrontKeySkill(_loc28_,param2,_loc27_);
                                                               if(!_loc9_[0])
                                                               {
                                                                  _loc28_ = _loc9_[1];
                                                                  if(_loc28_.releaseHeight && _loc28_.releaseHeight.length > 0)
                                                                  {
                                                                     _loc17_ = _loc28_.releaseHeight;
                                                                     _loc24_ = int(GameData.me.h);
                                                                     if(_loc17_[0] == 0)
                                                                     {
                                                                        if(_loc24_ > _loc17_[1])
                                                                        {
                                                                           continue;
                                                                        }
                                                                     }
                                                                     else if(_loc24_ < _loc17_[1])
                                                                     {
                                                                        continue;
                                                                     }
                                                                  }
                                                                  if(_loc28_.comboPrevSkill && _loc28_.comboPrevSkill.length > 0)
                                                                  {
                                                                     _loc6_ = getSkillDataByLvl(_loc28_);
                                                                     if(_loc6_)
                                                                     {
                                                                        if(_loc6_.stopComBo || DateManage.getInstance().getTime().time - (_loc6_.completeTime + int(_loc28_.comboPrevSkill[1])) > 0)
                                                                        {
                                                                           _loc11_ = int(_loc28_.comboPrevSkill[1]);
                                                                           continue;
                                                                        }
                                                                     }
                                                                  }
                                                                  _loc21_ = _loc28_;
                                                                  if(_loc6_)
                                                                  {
                                                                     if(int(_loc28_.firstSkill / 100) == 211102 || int(_loc28_.firstSkill / 100) == 211101 || int(_loc28_.firstSkill / 100) == 120202 || int(_loc28_.firstSkill / 100) == 211415)
                                                                     {
                                                                        _loc6_.completeTime = 0;
                                                                     }
                                                                  }
                                                                  break;
                                                               }
                                                            }
                                                            else if(int(_loc28_.prevAction[0]) == 0 && _loc28_.prevSkill.indexOf(GameData.me.curSkillID) >= 0 && checkBeforeComboChangeSkill(_loc28_))
                                                            {
                                                               _loc4_ = SkillActControl.getInstance().getActSkill(GameData.me.id);
                                                               if(_loc4_ && _loc4_.skillData.id == GameData.me.curSkillID)
                                                               {
                                                                  if(_loc28_.autoCast == 2 && !_loc4_.hitAutoCast())
                                                                  {
                                                                     continue;
                                                                  }
                                                               }
                                                               _loc9_ = checkFrontKeySkill(_loc28_,param2,_loc27_);
                                                               if(!_loc9_[0])
                                                               {
                                                                  _loc21_ = _loc28_ = _loc9_[1];
                                                                  break;
                                                               }
                                                            }
                                                            else if(int(_loc28_.prevAction[0]) == 0)
                                                            {
                                                               if(_loc28_.comboPrevSkill && _loc28_.comboPrevSkill.length > 0)
                                                               {
                                                                  _loc6_ = getSkillDataByLvl(_loc28_);
                                                                  if(_loc6_)
                                                                  {
                                                                     if(!(_loc6_.stopComBo || DateManage.getInstance().getTime().time - (_loc6_.completeTime + int(_loc28_.comboPrevSkill[1])) > 0))
                                                                     {
                                                                        _loc21_ = _loc28_;
                                                                        break;
                                                                     }
                                                                  }
                                                               }
                                                            }
                                                         }
                                                      }
                                                   }
                                                }
                                             }
                                          }
                                       }
                                    }
                                 }
                              }
                           }
                        }
                     }
                  }
               }
            }
         }
         if(_loc21_)
         {
            _loc21_.stopComBo = false;
         }
         return _loc21_;
      }
      
      private function getSkillDataByLvl(param1:SkillData) : SkillData
      {
         var _loc4_:int = 0;
         var _loc2_:int = int(param1.comboPrevSkill[0]);
         var _loc3_:SkillData = GameData.g_skillList.getSkill(_loc2_);
         if(param1.boxid == 8)
         {
            _loc4_ = 0;
            while(_loc4_ < 7)
            {
               _loc3_ = GameData.g_skillList.getSkill(_loc2_ + _loc4_ * 10);
               if(_loc3_)
               {
                  break;
               }
               _loc4_++;
            }
         }
         return _loc3_;
      }
      
      public function checkInBuffStateCanUse(param1:SkillData) : Boolean
      {
         var _loc2_:int = 0;
         if(param1.buffStateUse && param1.buffStateUse.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < param1.buffStateUse.length)
            {
               if(this.checkBuff(param1.buffStateUse[_loc2_]))
               {
                  return true;
               }
               _loc2_++;
            }
         }
         else if(param1.clearTargetBuff && param1.clearTargetBuff.length > 0)
         {
            return this.checkBuffByType(param1.clearTargetBuff);
         }
         return false;
      }
      
      public function releaseCheckBuff(param1:SkillData) : Boolean
      {
         var _loc6_:int = 0;
         var _loc4_:int = int(param1.buffCheck.length);
         var _loc3_:int = int(param1.buffCheck[_loc4_ - 1]);
         var _loc2_:Boolean = false;
         var _loc5_:Boolean = true;
         _loc6_ = 0;
         while(_loc6_ < param1.buffCheck.length - 1)
         {
            if(this.checkBuff(param1.buffCheck[_loc6_]))
            {
               _loc2_ = true;
               if(_loc3_ != 2)
               {
                  break;
               }
            }
            else
            {
               _loc5_ = false;
            }
            _loc6_++;
         }
         if(_loc3_ == 0 && _loc2_ || _loc3_ == 1 && !_loc2_ || _loc3_ == 2 && !_loc5_)
         {
            return false;
         }
         return true;
      }
      
      private function getDirRLUD() : Array
      {
         var _loc1_:Array = [0,0];
         if(KeyControl.state[KeyControl.gMoveLeftCode])
         {
            _loc1_[0] = -1;
         }
         else if(KeyControl.state[KeyControl.gMoveRightCode])
         {
            _loc1_[0] = 1;
         }
         if(KeyControl.state[KeyControl.gMoveUpCode])
         {
            _loc1_[1] = -1;
         }
         else if(KeyControl.state[KeyControl.gMoveDownCode])
         {
            _loc1_[1] = 1;
         }
         return _loc1_;
      }
      
      public function checkBuff(param1:int, param2:IroleData = null) : Boolean
      {
         var _loc4_:Dictionary = null;
         var _loc5_:IBuff = null;
         var _loc3_:IBuffContainer = GameData.me.buffContainer;
         if(param2)
         {
            _loc3_ = param2.buffContainer;
         }
         if(_loc3_)
         {
            _loc4_ = _loc3_.getAllBuff();
         }
         if(_loc4_)
         {
            for each(_loc5_ in _loc4_)
            {
               if(_loc5_ && _loc5_.data)
               {
                  if(_loc5_.data.id == param1)
                  {
                     return true;
                  }
               }
            }
         }
         return false;
      }
      
      public function getCurBuffList(param1:IroleData = null) : Array
      {
         var _loc4_:Dictionary = null;
         var _loc5_:IBuff = null;
         var _loc3_:IBuffContainer = GameData.me.buffContainer;
         var _loc2_:Array = [];
         if(param1)
         {
            _loc3_ = param1.buffContainer;
         }
         if(_loc3_)
         {
            _loc4_ = _loc3_.getAllBuff();
         }
         if(_loc4_)
         {
            for each(_loc5_ in _loc4_)
            {
               if(_loc5_ && _loc5_.data)
               {
                  _loc2_.push(_loc5_.data.id);
               }
            }
         }
         return _loc2_;
      }
      
      public function checkBuffByType(param1:Array, param2:PlayerData = null) : Boolean
      {
         var _loc5_:Dictionary = null;
         var _loc7_:IBuff = null;
         var _loc6_:int = 0;
         var _loc3_:Boolean = false;
         var _loc4_:IBuffContainer = GameData.me.buffContainer;
         if(param2)
         {
            _loc4_ = param2.buffContainer;
         }
         if(_loc4_)
         {
            _loc5_ = _loc4_.getAllBuff();
         }
         if(_loc5_)
         {
            for each(_loc7_ in _loc5_)
            {
               if(_loc7_ && _loc7_.data)
               {
                  _loc6_ = 0;
                  while(_loc6_ < param1.length)
                  {
                     _loc3_ = _loc7_.data.type == param1[_loc6_];
                     if(_loc3_)
                     {
                        break;
                     }
                     _loc6_++;
                  }
               }
               if(_loc3_)
               {
                  return true;
               }
            }
         }
         return _loc3_;
      }
      
      public function checkBeforeComboChangeSkill(param1:SkillData) : Boolean
      {
         if(param1.beforeCombo && param1.beforeCombo.length > 0)
         {
            if(param1.beforeCombo[0] == 0)
            {
               return !checkHSkillCanAttack(param1.beforeCombo[1]);
            }
            if(param1.beforeCombo[0] == 1)
            {
               return checkHSkillCanAttack(param1.beforeCombo[1]);
            }
         }
         return true;
      }
      
      public function checkHSkillCanAttack(param1:int) : Boolean
      {
         var _loc2_:SkillData = GameData.g_skillList.getSkill(param1);
         if(_loc2_)
         {
            if(this.checkTriggerHSkill() && _loc2_.coolTime == 0)
            {
               return true;
            }
         }
         return false;
      }
      
      public function checkTriggerHSkill() : Boolean
      {
         var _loc2_:SoulSlotXmlData = null;
         var _loc1_:Array = null;
         var _loc4_:int = 0;
         var _loc3_:Boolean = false;
         if(GameData.me)
         {
            _loc2_ = SoulModel.getInstance().getAttrKeyBox().getValue(GameData.me.soulID);
            if(_loc2_)
            {
               if(_loc2_.triggerHSkill.length > 0)
               {
                  _loc1_ = [];
                  _loc3_ = true;
                  _loc4_ = 0;
                  while(_loc4_ < _loc2_.triggerHSkill.length)
                  {
                     _loc1_ = _loc2_.triggerHSkill[_loc4_];
                     if(_loc1_ && _loc1_.length > 0)
                     {
                        if(!checkTriggerHSkillByType(_loc1_))
                        {
                           _loc3_ = false;
                           break;
                        }
                     }
                     _loc4_++;
                  }
               }
            }
         }
         return _loc3_;
      }
      
      public function checkTriggerHSkillByType(param1:Array) : Boolean
      {
         var _loc2_:int = 0;
         switch(param1[0])
         {
            case 1:
               return DoubleHitEffect.getInstance().getDoubleHitNum() >= param1[1];
            case 2:
               _loc2_ = GameData.me.HP * 100 / GameData.me.maxHP;
               return _loc2_ <= param1[1];
            case 3:
               return GameData.me.actID == 5 || GameData.me.actID == 6 || GameData.me.actID == 18;
            case 4:
               return this.checkBuff(param1[1]);
            case 5:
               return DoubleHitEffect.getInstance().getDoubleHitNum() >= param1[1] || this.checkBuff(param1[2]);
            case 6:
               return DoubleHitEffect.getInstance().getDoubleHitNum() >= param1[1] && this.checkBuff(param1[2]);
            case 7:
               return DoubleHitEffect.getInstance().getDoubleHitNum() >= param1[1] || DoubleHitEffect.getInstance().getDoubleHitNum() >= param1[3] && this.checkBuff(param1[2]);
            default:
               return false;
         }
      }
      
      public function checkStiffKeyCode(param1:int) : Boolean
      {
         var _loc3_:Player = null;
         var _loc2_:SkillData = null;
         if(GameData.me.actID == 60 || GameData.me.actID == 61)
         {
            return true;
         }
         keyCodeStiffAction = false;
         if(param1 != -1)
         {
            if(GameData.me.curSkillID > 0)
            {
               _loc3_ = RolePlayerControl.getInstance().getPlayer(GameData.me.id) as Player;
               if(_loc3_)
               {
                  _loc2_ = DataSkillControl.getInstance().readSimpleSkill(GameData.me.curSkillID);
                  keyCodeStiffAction = _loc3_.checkDSkillFrame(GameData.me.curSkillID) && _loc2_.boxid != 1;
                  if(_loc2_ && !keyCodeStiffAction)
                  {
                     if(_loc2_.stiffKeyCode && _loc2_.stiffKeyCode.length > 0)
                     {
                        keyCodeStiffAction = _loc2_.stiffKeyCode.indexOf(param1) >= 0 && _loc3_.checkDstiffFrame();
                     }
                  }
               }
            }
         }
         return keyCodeStiffAction;
      }
      
      public function checkStiffKeyCodeKillSkill(param1:int) : Boolean
      {
         var _loc2_:SkillData = null;
         var _loc4_:Player = null;
         var _loc3_:Boolean = false;
         if(param1 != -1 && GameData.me.soulID == 10033)
         {
            if(GameData.me.curSkillID > 0)
            {
               _loc2_ = DataSkillControl.getInstance().readSimpleSkill(GameData.me.curSkillID);
               if(_loc2_)
               {
                  if(_loc2_.stiffKeyCode && _loc2_.stiffKeyCode.length > 0)
                  {
                     _loc4_ = RolePlayerControl.getInstance().getPlayer(GameData.me.id) as Player;
                     if(_loc4_)
                     {
                        _loc3_ = _loc2_.stiffKeyCode.indexOf(param1) >= 0;
                     }
                  }
               }
            }
         }
         return _loc3_;
      }
      
      public function onKeyUpToCastSkill(param1:int) : void
      {
         var _loc5_:Array = null;
         var _loc2_:Array = null;
         var _loc3_:SkillData = null;
         var _loc4_:int = 0;
         if(m_isStop)
         {
            return;
         }
         if(GameData.me == null)
         {
            return;
         }
         if(!GameData.me.stiff && !checkStiffBuff(param1))
         {
            return;
         }
         switch(param1)
         {
            case KeyControl.gAttack_Code:
               if(KeyControl.state[KeyControl.gAttack_Code])
               {
                  castKeyUpSkill(GameData.g_skillKeyBox.getValue(KeyControl.gAttack_boxid));
               }
               break;
            case KeyControl.gAttack_1Code:
               if(KeyControl.state[KeyControl.gAttack_1Code])
               {
                  castKeyUpSkill(GameData.g_skillKeyBox.getValue(KeyControl.gAttack_1Box));
               }
               break;
            case KeyControl.gAttack_2Code:
               if(KeyControl.state[KeyControl.gAttack_2Code])
               {
                  castKeyUpSkill(GameData.g_skillKeyBox.getValue(KeyControl.gAttack_2Box));
               }
               break;
            case KeyControl.gAttack_3Code:
               if(KeyControl.state[KeyControl.gAttack_3Code])
               {
                  castKeyUpSkill(GameData.g_skillKeyBox.getValue(KeyControl.gAttack_3Box));
               }
               break;
            case KeyControl.gAttack_4Code:
               if(KeyControl.state[KeyControl.gAttack_4Code])
               {
                  castKeyUpSkill(GameData.g_skillKeyBox.getValue(KeyControl.gAttack_4Box));
               }
               break;
            case KeyControl.gAttack_6Code:
               if(KeyControl.state[KeyControl.gAttack_6Code])
               {
                  castKeyUpSkill(GameData.g_skillKeyBox.getValue(KeyControl.gAttack_12Box));
               }
               break;
            case KeyControl.gAttack_7Code:
               if(KeyControl.state[KeyControl.gAttack_7Code])
               {
                  _loc5_ = GameData.g_tempSkillList.getValues();
                  _loc2_ = [];
                  _loc4_ = 0;
                  while(_loc4_ < _loc5_.length)
                  {
                     _loc3_ = _loc5_[_loc4_];
                     _loc2_.push(_loc3_.id);
                     _loc4_++;
                  }
                  if(_loc2_.length > 0)
                  {
                     castKeyUpSkill(_loc2_);
                  }
               }
               break;
            case KeyControl.gAttack_5Code:
               if(KeyControl.state[KeyControl.gAttack_5Code])
               {
                  castKeyUpSkill(GameData.g_skillKeyBox.getValue(KeyControl.gAttack_11Box));
               }
               break;
            case KeyControl.gUse_1Code:
               if(KeyControl.state[KeyControl.gUse_1Code])
               {
                  castKeyUpSkill(GameData.g_skillKeyBox.getValue(KeyControl.gAttack_5Box));
               }
               break;
            case KeyControl.gUse_2Code:
               if(KeyControl.state[KeyControl.gUse_2Code])
               {
                  castKeyUpSkill(GameData.g_skillKeyBox.getValue(KeyControl.gAttack_6Box));
               }
               break;
            case KeyControl.gUse_3Code:
               if(KeyControl.state[KeyControl.gUse_3Code])
               {
                  castKeyUpSkill(GameData.g_skillKeyBox.getValue(KeyControl.gAttack_7Box));
               }
               break;
            case KeyControl.gUse_4Code:
               if(KeyControl.state[KeyControl.gUse_4Code])
               {
                  castKeyUpSkill(GameData.g_skillKeyBox.getValue(KeyControl.gAttack_8Box));
               }
               break;
            case KeyControl.gUse_5Code:
               if(KeyControl.state[KeyControl.gUse_5Code])
               {
                  castKeyUpSkill(GameData.g_skillKeyBox.getValue(KeyControl.gAttack_9Box));
               }
               break;
            case KeyControl.gUse_6Code:
               if(KeyControl.state[KeyControl.gUse_6Code])
               {
                  castKeyUpSkill(GameData.g_skillKeyBox.getValue(KeyControl.gAttack_10Box));
               }
         }
      }
      
      private function checkBuffCheckStiff(param1:Array, param2:SkillData) : Boolean
      {
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:Boolean = false;
         var _loc6_:int = 0;
         var _loc4_:Boolean = true;
         if(param2.buffCheck && param2.buffCheck.length > 0)
         {
            if(param2.buffCheck && param2.buffCheck.length > 0)
            {
               _loc7_ = int(param2.buffCheck.length);
               _loc5_ = int(param2.buffCheck[_loc7_ - 1]);
               _loc3_ = false;
               _loc6_ = 0;
               while(_loc6_ < _loc7_ - 1)
               {
                  if(_loc5_ == 1 && param1.indexOf(param2.buffCheck[_loc6_]) >= 0)
                  {
                     _loc3_ = true;
                     break;
                  }
                  if(_loc5_ == 0 && param1.indexOf(param2.buffCheck[_loc6_]) >= 0)
                  {
                     _loc4_ = false;
                     break;
                  }
                  _loc6_++;
               }
               if(_loc5_ == 1 && !_loc3_)
               {
                  _loc4_ = false;
               }
            }
         }
         return _loc4_;
      }
      
      public function checkStiffBuff(param1:int, param2:int = 0) : Boolean
      {
         var _loc7_:Player = null;
         var _loc4_:SkillData = null;
         var _loc3_:Array = null;
         var _loc6_:int = 0;
         GameData.g_MSStiffSKill = 0;
         var _loc5_:Array = getSkillArrByKeyCode(param1,false);
         if(_loc5_)
         {
            _loc7_ = RolePlayerControl.getInstance().getPlayer(GameData.me.id) as Player;
            _loc3_ = getCurBuffList();
            _loc6_ = 0;
            while(_loc6_ < _loc5_.length)
            {
               _loc4_ = GameData.g_skillList.getSkill(_loc5_[_loc6_]);
               if(_loc4_ && this.checkInBuffStateCanUse(_loc4_))
               {
                  return true;
               }
               if(_loc4_ && _loc7_)
               {
                  if(_loc4_.boxid != 1 && _loc4_.prevAction.indexOf(GameData.me.actID) >= 0 && _loc7_.checkDSkillFrame())
                  {
                     return true;
                  }
                  if(_loc4_.boxid == 1 && _loc7_.checkdAttackFrame())
                  {
                     return true;
                  }
                  if(_loc4_.markToMSStiff > 0 && _loc7_.checkMarkToMSStiff(_loc4_.markToMSStiff))
                  {
                     if(checkBuffCheckStiff(_loc3_,_loc4_))
                     {
                        GameData.g_MSStiffSKill = _loc4_.id;
                        return true;
                     }
                  }
                  if(param2 == 0 && _loc4_ && _loc4_.frontKeyCode && _loc4_.frontKeyCode[_loc4_.frontKeyCode.length - 1] == 10)
                  {
                     if(GameData.me.actID == _loc4_.frontKeyCode[0] && _loc7_.checkDSkillFrameBefore(_loc4_.frontKeyCode[1]))
                     {
                        return true;
                     }
                  }
               }
               if(param2 == 0 && GameData.g_ActKey.length > 0 && (param1 == 73 || param1 == 79) && GameData.me.actID == GameData.g_ActKey[0])
               {
                  return true;
               }
               _loc6_++;
            }
         }
         return false;
      }
      
      public function keyDownToCastSkill(param1:int) : Boolean
      {
         var _loc3_:Boolean = false;
         if(m_isStop)
         {
            return false;
         }
         if(GameData.me == null)
         {
            return undefined;
         }
         _loc3_ = SkillMeActControl.getInstance().checkStiffKeyCodeKillSkill(param1);
         if(_loc3_)
         {
            SkillActControl.getInstance().killSkillWhenPrepareByBuff(GameData.me,true);
            GameData.me.curSkillID = 0;
            return undefined;
         }
         if(!GameData.me.stiff && !checkStiffBuff(param1))
         {
            return undefined;
         }
         trace("keyCode = " + param1);
         var _loc2_:Array = getSkillArrByKeyCode(param1);
         if(_loc2_ && _loc2_.length)
         {
            return castKeyDownSkill(_loc2_,param1);
         }
         GameData.g_MSStiffSKill = 0;
         tri_skill_id = 0;
         return false;
      }
      
      public function getSkillArrByKeyCode(param1:int, param2:Boolean = true) : Array
      {
         var _loc5_:Array = null;
         var _loc7_:Array = null;
         var _loc3_:Array = null;
         var _loc4_:SkillData = null;
         _loc7_ = null;
         _loc3_ = null;
         _loc4_ = null;
         var _loc6_:int = 0;
         _loc7_ = null;
         _loc3_ = null;
         _loc4_ = null;
         if(ThousandTowerControl.getInstance().checkThousandTowerIsPop() || RoomControl.getInstance().stateData.roomType == 181082)
         {
            if(param1 == KeyControl.gAttack_7Code)
            {
               if(!param2 || !KeyControl.state[KeyControl.gAttack_7Code])
               {
                  _loc5_ = [];
                  _loc7_ = GameData.g_tempSkillList.getValues();
                  _loc3_ = [];
                  if(_loc7_.length > 0)
                  {
                     _loc4_ = _loc7_[0];
                     _loc5_.push(_loc4_.id);
                  }
               }
               return _loc5_;
            }
         }
         switch(param1)
         {
            case KeyControl.gAttack_Code:
               if(!param2 || !KeyControl.state[KeyControl.gAttack_Code])
               {
                  _loc5_ = GameData.g_skillKeyBox.getValue(KeyControl.gAttack_boxid);
               }
               break;
            case KeyControl.gAttack_1Code:
               if(!param2 || !KeyControl.state[KeyControl.gAttack_1Code])
               {
                  _loc5_ = GameData.g_skillKeyBox.getValue(KeyControl.gAttack_1Box);
               }
               break;
            case KeyControl.gAttack_2Code:
               if(!param2 || !KeyControl.state[KeyControl.gAttack_2Code])
               {
                  _loc5_ = GameData.g_skillKeyBox.getValue(KeyControl.gAttack_2Box);
               }
               break;
            case KeyControl.gAttack_3Code:
               if(!param2 || !KeyControl.state[KeyControl.gAttack_3Code])
               {
                  _loc5_ = GameData.g_skillKeyBox.getValue(KeyControl.gAttack_3Box);
               }
               break;
            case KeyControl.gAttack_4Code:
               if(!param2 || !KeyControl.state[KeyControl.gAttack_4Code])
               {
                  _loc5_ = GameData.g_skillKeyBox.getValue(KeyControl.gAttack_4Box);
               }
               break;
            case KeyControl.gAttack_5Code:
               if(!param2 || !KeyControl.state[KeyControl.gAttack_5Code])
               {
                  _loc5_ = GameData.g_skillKeyBox.getValue(KeyControl.gAttack_11Box);
               }
               break;
            case KeyControl.gAttack_6Code:
               if(!param2 || !KeyControl.state[KeyControl.gAttack_6Code])
               {
                  _loc5_ = GameData.g_skillKeyBox.getValue(KeyControl.gAttack_12Box);
               }
               break;
            case KeyControl.gAttack_7Code:
               if(!param2 || !KeyControl.state[KeyControl.gAttack_7Code])
               {
                  _loc5_ = [];
                  _loc7_ = GameData.g_tempSkillList.getValues();
                  _loc3_ = [];
                  if(ThousandTowerControl.getInstance().checkThousandTowerIsPop())
                  {
                     if(_loc7_.length > 0)
                     {
                        _loc4_ = _loc7_[0];
                        _loc5_.push(_loc4_.id);
                     }
                  }
                  else
                  {
                     _loc6_ = 0;
                     while(_loc6_ < _loc7_.length)
                     {
                        _loc4_ = _loc7_[_loc6_];
                        _loc5_.push(_loc4_.id);
                        _loc6_++;
                     }
                  }
               }
               break;
            case KeyControl.gAttack_8Code:
               if(!param2 || !KeyControl.state[KeyControl.gAttack_7Code])
               {
                  _loc5_ = [];
                  _loc7_ = GameData.g_tempSkillList.getValues();
                  _loc3_ = [];
                  if(_loc7_.length > 1)
                  {
                     _loc4_ = _loc7_[1];
                     _loc5_.push(_loc4_.id);
                  }
               }
               break;
            case KeyControl.gUse_1Code:
               if(!param2 || !KeyControl.state[KeyControl.gUse_1Code])
               {
                  _loc5_ = GameData.g_skillKeyBox.getValue(KeyControl.gAttack_5Box);
               }
               break;
            case KeyControl.gUse_2Code:
               if(!param2 || !KeyControl.state[KeyControl.gUse_2Code])
               {
                  _loc5_ = GameData.g_skillKeyBox.getValue(KeyControl.gAttack_6Box);
               }
               break;
            case KeyControl.gUse_3Code:
               if(!param2 || !KeyControl.state[KeyControl.gUse_3Code])
               {
                  _loc5_ = GameData.g_skillKeyBox.getValue(KeyControl.gAttack_7Box);
               }
               break;
            case KeyControl.gUse_4Code:
               if(!param2 || !KeyControl.state[KeyControl.gUse_4Code])
               {
                  _loc5_ = GameData.g_skillKeyBox.getValue(KeyControl.gAttack_8Box);
               }
               break;
            case KeyControl.gUse_5Code:
               if(!param2 || !KeyControl.state[KeyControl.gUse_5Code])
               {
                  _loc5_ = GameData.g_skillKeyBox.getValue(KeyControl.gAttack_9Box);
               }
               break;
            case KeyControl.gUse_6Code:
               if(!param2 || !KeyControl.state[KeyControl.gUse_6Code])
               {
                  _loc5_ = GameData.g_skillKeyBox.getValue(KeyControl.gAttack_10Box);
               }
               break;
            case -1:
               if(GameData.me.curSkillID != 0)
               {
                  _loc5_ = GameData.g_skillKeyBox.getValue(GameData.me.curSkillGroup);
               }
         }
         return _loc5_;
      }
      
      public function checkSkillReleaseDis() : Boolean
      {
         var _loc3_:int = 0;
         var _loc6_:HashMap = null;
         var _loc2_:Dictionary = null;
         var _loc4_:IDisplayData = null;
         var _loc7_:Monster = null;
         if(this.buffReleaseTempSkill || ThousandTowerControl.getInstance().checkThousandTowerIsPop())
         {
            return true;
         }
         var _loc1_:Boolean = false;
         var _loc5_:PassData = PassControl.getInstance().cachePassData;
         if(_loc5_)
         {
            if(_loc5_.passSkillEvent && _loc5_.passSkillEvent.length > 0)
            {
               _loc3_ = int(_loc5_.passSkillEvent[0][0]);
               switch(_loc3_)
               {
                  case 0:
                     _loc1_ = Boolean(1);
                     break;
                  case 1:
                     if(_loc5_.checkInArray(GameData.me.soulID,_loc5_.passSkillEvent[1]))
                     {
                        _loc1_ = SkillReleaseUtil.checkGroupSoulExtraSkill(GameData.me.soulID,_loc5_.passSkillEvent[1],_loc5_);
                     }
                     break;
                  case 2:
                     _loc6_ = HitTestCampManage.getCompanionMap(1);
                     if(_loc6_)
                     {
                        _loc2_ = _loc6_.content;
                        for each(_loc4_ in _loc2_)
                        {
                           if(!_loc4_.isDead)
                           {
                              if(_loc4_ is IroleData)
                              {
                                 if(_loc4_.id < 0)
                                 {
                                    _loc7_ = RoleMonsterControl.getInstance().getMonster(_loc4_.id) as Monster;
                                    if(_loc5_.checkInArray(_loc7_.monsterInfo.id,_loc5_.passSkillEvent[2]))
                                    {
                                       _loc1_ = Boolean(checkPassSkillDis(_loc4_,_loc5_.passSkillEvent[3][0]));
                                       if(_loc1_)
                                       {
                                          break;
                                       }
                                    }
                                 }
                              }
                           }
                        }
                     }
                     break;
                  case 3:
                     if(_loc5_.checkInArray(GameData.me.soulID,_loc5_.passSkillEvent[1]))
                     {
                        _loc1_ = SkillReleaseUtil.checkGroupSoulDis(_loc5_.passSkillEvent[1],_loc5_);
                     }
                     if(!_loc1_)
                     {
                        if(_loc5_.checkInArray(GameData.me.soulID,_loc5_.passSkillEvent[2]))
                        {
                           _loc1_ = SkillReleaseUtil.checkGroupSoulExtraSkill(GameData.me.soulID,_loc5_.passSkillEvent[2],_loc5_);
                        }
                     }
                     break;
                  case 4:
                     if(this.checkBuff(int(_loc5_.passSkillEvent[1][0])))
                     {
                        _loc1_ = SkillReleaseUtil.checkTeamerDistance(int(_loc5_.passSkillEvent[2][0])) || int(_loc5_.passSkillEvent[2][0]) == 0;
                     }
               }
            }
         }
         return _loc1_;
      }
      
      private function checkOtherPlayerhasBuff(param1:int) : Boolean
      {
         var _loc5_:Array = null;
         var _loc7_:HashMap = null;
         var _loc8_:int = 0;
         var _loc2_:IroleData = null;
         var _loc4_:Array = [];
         var _loc3_:Array = [];
         _loc5_ = HitTestCampManage.getEnemyMap(GameData.me.social);
         var _loc9_:Boolean = Boolean(staticCFG.isPkMode);
         for each(_loc7_ in _loc5_)
         {
            _loc3_.push(_loc7_.content);
            for each(var _loc6_:Dictionary in _loc3_)
            {
               for each(_loc2_ in _loc6_)
               {
                  if(_loc2_.y > 120)
                  {
                     if(_loc9_)
                     {
                        if(_loc2_ is PlayerData)
                        {
                           _loc4_.push(_loc2_);
                        }
                     }
                     else
                     {
                        _loc4_.push(_loc2_);
                     }
                  }
               }
            }
         }
         if(_loc4_.length > 0)
         {
            _loc8_ = 0;
            while(_loc8_ < _loc4_.length)
            {
               _loc2_ = _loc4_[_loc8_];
               if(checkBuff(param1,_loc2_))
               {
                  otherPlay = _loc2_;
                  return true;
               }
               _loc8_++;
            }
         }
         otherPlay = GameData.me;
         return true;
      }
      
      private function checkOtherPlayerhasBuff_Bak(param1:int) : Boolean
      {
         var _loc5_:Array = null;
         var _loc7_:HashMap = null;
         var _loc8_:int = 0;
         var _loc2_:IroleData = null;
         var _loc4_:Array = [];
         var _loc3_:Array = [];
         _loc5_ = HitTestCampManage.getEnemyMap(3);
         for each(_loc7_ in _loc5_)
         {
            _loc3_.push(_loc7_.content);
            for each(var _loc6_:Dictionary in _loc3_)
            {
               for each(_loc2_ in _loc6_)
               {
                  if(_loc2_.y > 120)
                  {
                     _loc4_.push(_loc2_);
                  }
               }
            }
         }
         if(_loc4_.length > 0)
         {
            _loc8_ = 0;
            while(_loc8_ < _loc4_.length)
            {
               _loc2_ = _loc4_[_loc8_];
               if(checkBuff(param1,_loc2_))
               {
                  otherPlay = _loc2_;
                  return true;
               }
               _loc8_++;
            }
         }
         return false;
      }
      
      public function castMoveToBuffOtherSkill(param1:SkillData, param2:Point = null, param3:* = 0) : Boolean
      {
         var _loc4_:ISkillAct = null;
         if(!checkOtherPlayerhasBuff(param1.hasBuffId))
         {
            return false;
         }
         if(!otherPlay)
         {
            return false;
         }
         if(isSkillAlowToCast(param1))
         {
            if(!param2)
            {
               if(otherPlay)
               {
                  if(otherPlay.panelDir > 0)
                  {
                     param2 = new Point(otherPlay.x - 100,otherPlay.y);
                  }
                  else
                  {
                     param2 = new Point(otherPlay.x + 100,otherPlay.y);
                  }
               }
            }
            if(!param2)
            {
               return false;
            }
            GameData.me.panelDir = otherPlay.panelDir;
            param1.newPos = param2;
            _loc4_ = SkillActControl.getInstance().actSkill(param1,GameData.me);
            listenSkillHitTest(_loc4_);
            if(param3 > 0)
            {
               this.setSkillLockTimeNew(param1,param3);
            }
            return true;
         }
         return false;
      }
      
      private function castMoveToBuffOtherSkillZ(param1:SkillData, param2:Point = null, param3:* = 0) : Boolean
      {
         var _loc4_:ISkillAct = null;
         if(!checkOtherPlayerhasBuff(param1.hasBuffId))
         {
            return false;
         }
         if(!otherPlay)
         {
            return false;
         }
         if(isSkillAlowToCast(param1))
         {
            if(!param2)
            {
               if(otherPlay)
               {
                  param2 = new Point(otherPlay.x,otherPlay.y);
               }
            }
            if(!param2)
            {
               return false;
            }
            GameData.me.panelDir = otherPlay.panelDir;
            param1.newPos = param2;
            _loc4_ = SkillActControl.getInstance().actSkill(param1,GameData.me);
            listenSkillHitTest(_loc4_);
            if(param3 > 0)
            {
               this.setSkillLockTimeNew(param1,param3);
            }
            return true;
         }
         return false;
      }
      
      public function checkMeSkillCdAddBuff(param1:Boolean = false) : void
      {
         var _loc2_:SkillData = null;
         if(!param1)
         {
            if(staticCFG.GameArea == 1 || Boolean(staticCFG.isCommonArea()))
            {
               return;
            }
            if(MapControl.getInstance().mapData.isParkourInstance)
            {
               return;
            }
         }
         if(GameData.g_checkSkillCdAddBuff[0] > 0)
         {
            _loc2_ = GameData.g_skillList.getSkill(GameData.g_checkSkillCdAddBuff[0]);
            if(_loc2_)
            {
               if(_loc2_.coolTime == 0 && !this.checkBuff(GameData.g_checkSkillCdAddBuff[1]))
               {
                  Send.sendPlayerSkillCdDown(GameData.g_checkSkillCdAddBuff[0]);
               }
            }
         }
      }
   }
}

