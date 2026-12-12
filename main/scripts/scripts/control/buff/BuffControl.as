package control.buff
{
   import Loading.LoadingConf;
   import cfg.Global;
   import control.KeyControl;
   import control.TweenControl;
   import control.buff.container.BuffContainer;
   import control.buff.server.BuffAddColor;
   import control.buff.server.BuffAddMask;
   import control.buff.server.BuffBladestorm;
   import control.buff.server.BuffBlockToMove;
   import control.buff.server.BuffChain;
   import control.buff.server.BuffChangeAct;
   import control.buff.server.BuffChangeHPMPConstant;
   import control.buff.server.BuffChangeHPMPNow;
   import control.buff.server.BuffChangeHeight;
   import control.buff.server.BuffChangeIdleAction;
   import control.buff.server.BuffChangeModel;
   import control.buff.server.BuffChangeProperty;
   import control.buff.server.BuffChangePropertyForever;
   import control.buff.server.BuffChangeSkill;
   import control.buff.server.BuffChangeSpeed;
   import control.buff.server.BuffCommon;
   import control.buff.server.BuffCustom;
   import control.buff.server.BuffDamageDelay;
   import control.buff.server.BuffDamageFloor;
   import control.buff.server.BuffDoubleExp;
   import control.buff.server.BuffFullHide;
   import control.buff.server.BuffGhost;
   import control.buff.server.BuffHiding;
   import control.buff.server.BuffInvincible;
   import control.buff.server.BuffLockHPMP;
   import control.buff.server.BuffMoveCtrlKey;
   import control.buff.server.BuffMovePoint;
   import control.buff.server.BuffNotreduceHP;
   import control.buff.server.BuffPause;
   import control.buff.server.BuffPauseTime;
   import control.buff.server.BuffReleaseExtraSkill;
   import control.buff.server.BuffRestricMoveJump;
   import control.buff.server.BuffRestrictAction;
   import control.buff.server.BuffRestrictSkill;
   import control.buff.server.BuffScale;
   import control.buff.server.BuffSkillLessCost;
   import control.buff.server.BuffSuper;
   import control.buff.server.BuffSwimSoul;
   import control.buff.server.BuffSwitchKeyCode;
   import control.data.DataSkillControl;
   import control.player.RoleControl;
   import control.player.me.SkillMeActControl;
   import data.BuffData;
   import data.GameData;
   import data.IroleData;
   import data.RoleData;
   import data.skill.SkillData;
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import net.protocol.fight.Send;
   import ui.log.LogManager;
   import ui.profile.RoleInfoManager;
   import ui.prompt.PromptControl;
   
   public class BuffControl
   {
      
      private static var g_instance:BuffControl;
      
      private var m_vecChains:Vector.<MovieClip> = new Vector.<MovieClip>();
      
      public function BuffControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单列");
         }
      }
      
      public static function getInstance() : BuffControl
      {
         if(g_instance == null)
         {
            g_instance = new BuffControl();
         }
         return g_instance;
      }
      
      public function disperseBuff(param1:int, param2:Object) : void
      {
         var _loc3_:IroleData = null;
         if(param1 > 0)
         {
            _loc3_ = GameData.g_playerList.getPlayer(param1);
         }
         else
         {
            _loc3_ = GameData.g_monsterList.getMonster(param1);
         }
         if(_loc3_ && _loc3_.buffContainer)
         {
            _loc3_.buffContainer.disperseBuff(param2);
         }
         updateOtherPlayerFace(param1);
      }
      
      public function removeBuff(param1:int, param2:Object, param3:Array = null) : void
      {
         var _loc4_:IroleData = null;
         if(param1 > 0)
         {
            _loc4_ = GameData.g_playerList.getPlayer(param1);
         }
         else
         {
            _loc4_ = GameData.g_monsterList.getMonster(param1);
         }
         if(_loc4_ && _loc4_.buffContainer)
         {
            _loc4_.buffContainer.removeBuff(param2,param3);
         }
         if(!(param2 is IClientBuff))
         {
            return;
         }
         updateOtherPlayerFace(param1);
      }
      
      public function addClientBuff(param1:IBuff, param2:int) : void
      {
         var _loc3_:IroleData = null;
         if(!(param1 is IClientBuff))
         {
            return;
         }
         if(param2 > 0)
         {
            _loc3_ = GameData.g_playerList.getPlayer(param2);
         }
         else
         {
            _loc3_ = GameData.g_monsterList.getMonster(param2);
         }
         if(_loc3_ == null)
         {
            if(GameData.g_audienceList.getPlayer(param2) == null)
            {
               return;
            }
            _loc3_ = GameData.g_audienceList.getPlayer(param2);
         }
         if(_loc3_.buffContainer == null)
         {
            _loc3_.buffContainer = new BuffContainer(_loc3_);
            TweenControl.getInstance().addTween(_loc3_.buffContainer);
         }
         _loc3_.buffContainer.addBuff(param1);
         if(param2 == _loc3_.id)
         {
            LogManager.logTrace("Me buff added:",param1.id.toString());
         }
      }
      
      public function addBuff(param1:uint, param2:int, param3:int, param4:int, param5:int, param6:int = 0, param7:int = 0, param8:int = 0) : void
      {
         var _loc13_:IroleData = null;
         var _loc10_:BuffData = null;
         var _loc9_:int = 0;
         var _loc11_:int = 0;
         var _loc14_:int = 0;
         var _loc12_:int = 0;
         var _loc15_:SkillData = null;
         if(LoadingConf.g_releaseVer)
         {
         }
         if(param1 == 7016)
         {
            return;
         }
         if(param2 > 0)
         {
            _loc13_ = GameData.g_playerList.getPlayer(param2);
         }
         else
         {
            _loc13_ = GameData.g_monsterList.getMonster(param2);
         }
         if(_loc13_ == null)
         {
            return;
         }
         if(_loc13_.HP <= 0)
         {
            return;
         }
         if(_loc13_.buffContainer == null)
         {
            _loc13_.buffContainer = new BuffContainer(_loc13_);
            TweenControl.getInstance().addTween(_loc13_.buffContainer);
         }
         _loc13_.buffContainer.disperseBuff(param1);
         _loc10_ = DataSkillControl.getInstance().readBuffCFG(param1);
         _loc10_.effectRoleID = param2;
         _loc10_.senderId = param6;
         _loc10_.effectPropertyID = param3;
         _loc10_.effectValue = param4;
         _loc10_.time = param5;
         _loc10_.changeValue = param7;
         _loc10_.skinId = param8;
         var _loc16_:IBuff = getBuffByType(_loc10_.type,_loc10_);
         if(_loc16_ == null)
         {
            return;
         }
         _loc13_.buffContainer.addBuff(_loc16_);
         if(_loc13_.id == GameData.me.id)
         {
            _loc9_ = SkillMeActControl.getInstance().KeepDelayBuffKeyCode;
            if(!KeyControl.state[78] && _loc9_ == 0)
            {
               this.checkDelayBuff();
            }
            if(_loc9_ > 0 && !KeyControl.state[_loc9_])
            {
               this.checkDelayBuff();
            }
         }
         if(param6 == GameData.me.id && _loc13_.social != GameData.me.social)
         {
            _loc11_ = 0;
            while(_loc11_ < GameData.g_nextSkillBuff.length)
            {
               _loc14_ = int(GameData.g_nextSkillBuff[_loc11_].length);
               _loc12_ = int(GameData.g_nextSkillBuff[_loc11_].indexOf(param1));
               if(_loc12_ >= 0)
               {
                  _loc15_ = DataSkillControl.getInstance().readSimpleSkill(GameData.g_nextSkillBuff[_loc11_][_loc14_ - 1]);
                  SkillMeActControl.getInstance().setSkillLockTimeNewFromOther(_loc15_);
                  GameData.g_nextSkillBuff.splice(_loc11_,1);
                  break;
               }
               _loc11_++;
            }
         }
      }
      
      public function updateOtherPlayerFace(param1:int) : void
      {
         var _loc2_:RoleData = null;
         if(param1 > 0)
         {
            _loc2_ = GameData.g_playerList.getPlayer(param1);
         }
         if(_loc2_)
         {
            RoleInfoManager.updateRole(_loc2_);
            RoleInfoManager.updataRoleBuff(_loc2_);
         }
      }
      
      public function removeRoleBuffContainer(param1:IroleData) : void
      {
         if(param1)
         {
            if(param1.buffContainer)
            {
               param1.buffContainer.destroy();
               param1.buffContainer = null;
            }
            RoleControl.getInstance().updateOtherPlayerFace(param1.id,0);
         }
      }
      
      private function getBuffByType(param1:int, param2:BuffData) : IBuff
      {
         var _loc3_:IBuff = null;
         switch(param1)
         {
            case 7:
               _loc3_ = new BuffInvincible(param2);
               break;
            case 8:
            case 67:
               if(param2.actId == 0)
               {
                  _loc3_ = new BuffSuper(param2);
               }
               else
               {
                  _loc3_ = new BuffBladestorm(param2);
               }
               break;
            case 26:
            case 40:
            case 55:
            case 58:
            case 60:
            case 61:
            case 54:
               _loc3_ = new BuffCustom(param2);
               break;
            case 6:
               _loc3_ = new BuffScale(param2);
               break;
            case 14:
               _loc3_ = new BuffPause(param2);
               break;
            case 30:
               _loc3_ = new BuffPauseTime(param2);
               break;
            case 12:
               _loc3_ = new BuffChangeIdleAction(param2);
               break;
            case 1:
            case 2:
               _loc3_ = new BuffChangeHPMPNow(param2);
               break;
            case 3:
            case 4:
               _loc3_ = new BuffChangeHPMPConstant(param2);
               break;
            case 66:
               if(param2.effectRoleID < 0)
               {
                  _loc3_ = new BuffChangeHPMPConstant(param2);
               }
               break;
            case 9:
               _loc3_ = new BuffRestrictAction(param2);
               break;
            case 13:
               _loc3_ = new BuffBlockToMove(param2);
               break;
            case 5:
            case 39:
               _loc3_ = new BuffChangeProperty(param2);
               break;
            case 11:
               _loc3_ = new BuffRestricMoveJump(param2);
               break;
            case 10:
               _loc3_ = new BuffRestrictSkill(param2);
               break;
            case 15:
            case 18:
            case 19:
            case 20:
            case 21:
            case 22:
               _loc3_ = new BuffChangePropertyForever(param2);
               break;
            case 16:
               _loc3_ = new BuffSwitchKeyCode(param2);
               break;
            case 24:
               _loc3_ = new BuffChangeSpeed(param2);
               break;
            case 25:
               _loc3_ = new BuffDoubleExp(param2);
               break;
            case 27:
               _loc3_ = new BuffDamageDelay(param2);
               break;
            case 28:
               _loc3_ = new BuffHiding(param2);
               break;
            case 31:
               _loc3_ = new BuffLockHPMP(param2);
               break;
            case 32:
               _loc3_ = new BuffChangeModel(param2);
               break;
            case 29:
               trace("生成新的亡灵状态Buff");
               _loc3_ = new BuffGhost(param2);
               break;
            case 33:
               _loc3_ = new BuffCommon(param2);
               break;
            case 34:
               _loc3_ = new BuffSkillLessCost(param2);
               break;
            case 56:
               _loc3_ = new BuffSkillLessCost(param2);
               break;
            case 37:
               _loc3_ = new BuffChain(param2);
               break;
            case 36:
               _loc3_ = new BuffNotreduceHP(param2);
               break;
            case 38:
               _loc3_ = new BuffDamageFloor(param2);
               break;
            case 42:
               _loc3_ = new BuffMovePoint(param2);
               break;
            case 59:
               _loc3_ = new BuffMoveCtrlKey(param2);
               break;
            case 44:
               _loc3_ = new BuffSwimSoul(param2);
               break;
            case 46:
               _loc3_ = new BuffReleaseExtraSkill(param2);
               break;
            case 47:
               _loc3_ = new BuffChangeSkill(param2);
               break;
            case 48:
               _loc3_ = new BuffSuper(param2);
               break;
            case 50:
               _loc3_ = new BuffFullHide(param2);
               break;
            case 51:
               _loc3_ = new BuffChangeHeight(param2);
               break;
            case 53:
               _loc3_ = new BuffAddMask(param2);
               break;
            case 57:
               _loc3_ = new BuffAddColor(param2);
               break;
            case 65:
               _loc3_ = new BuffChangeAct(param2);
         }
         return _loc3_;
      }
      
      public function getChains() : MovieClip
      {
         var _loc1_:MovieClip = null;
         if(m_vecChains.length > 1)
         {
            _loc1_ = m_vecChains.pop();
         }
         else
         {
            _loc1_ = Global.g_ResourcesManager.getResForDisObj("SJ_InstanceView_Chain") as MovieClip;
         }
         if(_loc1_ == null)
         {
            PromptControl.getInstance().debugText("锁链资源有问题哦");
            return null;
         }
         _loc1_.play();
         return _loc1_;
      }
      
      public function setChains(param1:MovieClip) : void
      {
         if(param1 == null)
         {
            PromptControl.getInstance().debugText("锁链资源有问题哦");
            return;
         }
         param1.stop();
         if(m_vecChains.length < 30)
         {
            m_vecChains.push(param1);
         }
      }
      
      public function checkDelayBuff() : Boolean
      {
         var _loc2_:Dictionary = null;
         var _loc3_:IBuff = null;
         var _loc1_:IBuffContainer = GameData.me.buffContainer;
         if(_loc1_)
         {
            _loc2_ = _loc1_.getAllBuff();
         }
         if(_loc2_)
         {
            for each(_loc3_ in _loc2_)
            {
               if(!(_loc3_ && _loc3_.data))
               {
                  continue;
               }
               if(!(_loc3_.data.delayEvent && _loc3_.data.delayEvent.length > 0))
               {
                  continue;
               }
               switch(_loc3_.data.delayEvent[0])
               {
                  case 1:
                     Send.sendDelayBuff(_loc3_.data.id);
                     return true;
                  case 2:
                     Send.sendDelayBuff(_loc3_.data.id,1);
               }
            }
         }
         return false;
      }
   }
}

