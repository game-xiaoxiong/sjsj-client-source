package control.player
{
   import animation.BaseTween;
   import animation.ITweenAnimation;
   import cfg.Global;
   import cfg.constCFG;
   import control.KeyControl;
   import control.MessageControl;
   import control.TweenControl;
   import control.data.DataActionControl;
   import control.player.me.SkillMeActControl;
   import control.skill.SkillActControl;
   import control.vibrate.VibrateControl;
   import data.ActionData;
   import data.GameData;
   import data.IroleData;
   import data.RoleData;
   import data.skill.SkillData;
   import flash.events.Event;
   import flash.utils.Dictionary;
   import utils.MoveUtils;
   
   public class ActionControl
   {
      
      public static const NORMAL_JUMP_HEIGHT:int = -150;
      
      public static const NORMAL_JUMP_TIME:int = 320;
      
      private static var g_instance:ActionControl;
      
      private var jumpUpTweenDic:Dictionary = new Dictionary();
      
      private var jumpDownTweenDic:Dictionary = new Dictionary();
      
      private var m_shake:Boolean;
      
      public var doubleJump:Boolean;
      
      public function ActionControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单列");
         }
      }
      
      public static function getInstance() : ActionControl
      {
         if(g_instance == null)
         {
            g_instance = new ActionControl();
         }
         return g_instance;
      }
      
      public static function getJumpTime(param1:int) : int
      {
         if(param1 < 0)
         {
            param1 = -param1;
         }
         return Math.sqrt(param1 * 2 / constCFG.GRAVITY) * 100;
      }
      
      public function clear() : void
      {
         var _loc1_:ITweenAnimation = null;
         for each(_loc1_ in jumpUpTweenDic)
         {
            _loc1_.removeEventListener("complete",onJumpUpComplete);
            TweenControl.getInstance().removeTween(_loc1_);
         }
         for each(_loc1_ in jumpDownTweenDic)
         {
            _loc1_.removeEventListener("complete",onJumpDownComplete);
            TweenControl.getInstance().removeTween(_loc1_);
         }
         jumpUpTweenDic = new Dictionary();
         jumpDownTweenDic = new Dictionary();
         SkillMeActControl.getInstance().keyCodeStiffAction = false;
      }
      
      public function removeJumpUpAndDownNormally(param1:IroleData) : void
      {
         var _loc2_:ITweenAnimation = null;
         if(jumpUpTweenDic[param1.id] && param1.h == -150)
         {
            _loc2_ = jumpUpTweenDic[param1.id];
            _loc2_.removeEventListener("complete",onJumpUpComplete);
            _loc2_.destroy();
            TweenControl.getInstance().removeTween(_loc2_);
            delete jumpUpTweenDic[param1.id];
         }
         if(jumpDownTweenDic[param1.id] && param1.h == 0)
         {
            _loc2_ = jumpDownTweenDic[param1.id];
            _loc2_.removeEventListener("complete",onJumpDownComplete);
            _loc2_.destroy();
            TweenControl.getInstance().removeTween(_loc2_);
            delete jumpDownTweenDic[param1.id];
         }
      }
      
      public function stopJumpUpOrDnow(param1:int) : void
      {
         var _loc2_:ITweenAnimation = null;
         if(jumpUpTweenDic[param1])
         {
            _loc2_ = jumpUpTweenDic[param1];
            _loc2_.stop();
         }
         if(jumpDownTweenDic[param1])
         {
            _loc2_ = jumpDownTweenDic[param1];
            _loc2_.stop();
         }
      }
      
      public function resumeJumpUpOrDnow(param1:int) : void
      {
         var _loc2_:ITweenAnimation = null;
         if(jumpUpTweenDic[param1])
         {
            _loc2_ = jumpUpTweenDic[param1];
            _loc2_.resume();
         }
         if(jumpDownTweenDic[param1])
         {
            _loc2_ = jumpDownTweenDic[param1];
            _loc2_.resume();
         }
      }
      
      public function forceRemoveJumpUpAndDown(param1:IroleData) : void
      {
         var _loc2_:ITweenAnimation = null;
         if(jumpUpTweenDic[param1.id])
         {
            _loc2_ = jumpUpTweenDic[param1.id];
            _loc2_.removeEventListener("complete",onJumpUpComplete);
            _loc2_.destroy();
            param1.jumpSpeedX = 0;
            TweenControl.getInstance().removeTween(_loc2_);
            delete jumpUpTweenDic[param1.id];
         }
         if(jumpDownTweenDic[param1.id])
         {
            _loc2_ = jumpDownTweenDic[param1.id];
            _loc2_.removeEventListener("complete",onJumpDownComplete);
            _loc2_.destroy();
            param1.jumpSpeedX = 0;
            TweenControl.getInstance().removeTween(_loc2_);
            delete jumpDownTweenDic[param1.id];
         }
      }
      
      public function getJumpUpTween(param1:int) : ITweenAnimation
      {
         return jumpUpTweenDic[param1];
      }
      
      public function addJumpUporJumpDownByActId(param1:IroleData) : void
      {
         if(param1.h == 0)
         {
            return;
         }
         if(jumpUpTweenDic[param1.id] == null)
         {
            if(param1.actID == 5 || param1.actID == 35)
            {
               startJumpUp(param1,-150,320 * (1 - param1.h / -150));
            }
         }
         if(jumpDownTweenDic[param1.id] == null)
         {
            if(param1.actID == 6)
            {
               startJumpDown(param1);
            }
            else if(param1.actID > 13)
            {
               startJumpDown(param1,getJumpTime(param1.h));
            }
         }
      }
      
      public function startJumpOnCasterSkill(param1:SkillData, param2:IroleData) : void
      {
         if(param1.isEffectByGravity == 0)
         {
            return;
         }
         if(jumpUpTweenDic[param2.id] == null)
         {
            if(param1.actionID == 5)
            {
               startJumpUp(param2,-150,320 * (1 - param2.h / -150));
            }
         }
         if(param2.h == 0)
         {
            return;
         }
         if(jumpDownTweenDic[param2.id] == null)
         {
            if(param2.actID == 6)
            {
               startJumpDown(param2);
            }
            else if(param2.actID > 13)
            {
               startJumpDown(param2,getJumpTime(param2.h));
            }
         }
      }
      
      public function startJumpUpWhenSkillEnd(param1:int, param2:int, param3:IroleData) : void
      {
         if(param1 > 0)
         {
            startJumpUp(param3,param3.h + param1,getJumpTime(param3.h + param1),false);
         }
         else
         {
            startJumpDown(param3,getJumpTime(param3.h));
         }
      }
      
      public function startRoleUp(param1:IroleData, param2:int = -150, param3:int = 320, param4:Boolean = true) : void
      {
         var _loc5_:BaseTween = new BaseTween();
         _loc5_.tweenType = 5;
         _loc5_.doAction = false;
         _loc5_.start(param1,"h",param1.h,param2,param3);
         _loc5_.addEventListener("complete",onJumpUpComplete);
         TweenControl.getInstance().addTween(_loc5_);
         if((param1.dir & 0x0A) != 0 || (param1.dir & 8) != 0)
         {
            param1.jumpSpeedX = param1.speedX * param1.panelDir;
         }
         if(param4)
         {
            param1.h += 1;
         }
         jumpUpTweenDic[param1.id] = _loc5_;
      }
      
      public function startRoleDown(param1:IroleData, param2:int = 320, param3:Boolean = false) : void
      {
         if(jumpUpTweenDic[param1.id])
         {
            for each(tween in jumpUpTweenDic)
            {
               tween.removeEventListener("complete",onJumpUpComplete);
               TweenControl.getInstance().removeTween(tween);
            }
         }
         if(param1.h == 0)
         {
            this.dealJumpDownEnd(param1);
            return;
         }
         var _loc4_:BaseTween = new BaseTween();
         _loc4_.tweenType = 6;
         _loc4_.start(param1,"h",param1.h,0,param2);
         _loc4_.addEventListener("complete",onJumpDownComplete);
         TweenControl.getInstance().addTween(_loc4_);
         jumpDownTweenDic[param1.id] = _loc4_;
      }
      
      public function startJumpUp(param1:IroleData, param2:int = -150, param3:int = 320, param4:Boolean = true) : void
      {
         var _loc5_:BaseTween = new BaseTween();
         _loc5_.tweenType = 5;
         _loc5_.start(param1,"h",param1.h,param2,param3);
         _loc5_.addEventListener("complete",onJumpUpComplete);
         TweenControl.getInstance().addTween(_loc5_);
         if((param1.dir & 0x0A) != 0 || (param1.dir & 8) != 0)
         {
            param1.jumpSpeedX = param1.speedX * param1.panelDir;
         }
         if(param4)
         {
            param1.h += 1;
         }
         var _loc6_:Boolean = SkillMeActControl.getInstance().checkStiffKeyCode(KeyControl.gJump_Code);
         if(_loc6_)
         {
            param1.actID = 1;
         }
         if(param1.actID == 2 || param1.actID == 1 || param1.actID == 3 || param1.actID == 33 || param1.actID == 38 || param1.actID == 50 || param1.actID == 37 || param1.actID == 34 || param1.actID == 4 || param1.actID == 32 || param1.actID == 40)
         {
            param1.actID = 5;
         }
         else if(SkillActControl.getInstance().isPrepareSkill)
         {
            param1.actID = 5;
         }
         jumpUpTweenDic[param1.id] = _loc5_;
      }
      
      private function onJumpUpComplete(param1:Event) : void
      {
         var _loc2_:BaseTween = param1.target as BaseTween;
         var _loc3_:IroleData = _loc2_.target as IroleData;
         forceRemoveJumpUpAndDown(_loc3_);
         if(_loc2_.doAction)
         {
            startJumpDown(_loc3_,getJumpTime(_loc3_.h));
         }
      }
      
      public function startJumpDown(param1:IroleData, param2:int = 320, param3:Boolean = false) : void
      {
         SkillMeActControl.getInstance().keyCodeStiffAction = false;
         if(jumpUpTweenDic[param1.id])
         {
            return;
         }
         if(param1.actID == 5 || param1.actID == 35)
         {
            param1.actID = 6;
         }
         if(param1.h == 0)
         {
            this.dealJumpDownEnd(param1);
            return;
         }
         m_shake = param3;
         var _loc4_:BaseTween = new BaseTween();
         _loc4_.tweenType = 6;
         _loc4_.start(param1,"h",param1.h,0,param2);
         _loc4_.addEventListener("complete",onJumpDownComplete);
         TweenControl.getInstance().addTween(_loc4_);
         jumpDownTweenDic[param1.id] = _loc4_;
      }
      
      private function onJumpDownComplete(param1:Event) : void
      {
         var _loc3_:RoleData = null;
         var _loc5_:ActionData = null;
         var _loc2_:ActionData = null;
         var _loc6_:BaseTween = param1.target as BaseTween;
         TweenControl.getInstance().removeTween(_loc6_);
         var _loc4_:IroleData = _loc6_.target as IroleData;
         this.dealJumpDownEnd(_loc4_);
         if(m_shake)
         {
            VibrateControl.getInstance().addVibrateByCFGID(-1,Global.g_SceneManager,12,0);
         }
         m_shake = false;
         _loc3_ = GameData.g_playerList.getPlayer(_loc4_.id);
         if(_loc3_ && _loc3_.footId > 0)
         {
            if(!_loc3_.buffContainer || _loc3_.buffContainer.getBuffByType(28).length <= 0)
            {
               _loc5_ = DataActionControl.getInstance().getActionData("ACT_movie",-1,_loc3_.leftFootResId);
               if(_loc5_)
               {
                  RoleSceneEffectControl.getInstance().addEffectItem(_loc3_.leftFootResId,_loc3_.x - _loc5_.m_x * _loc3_.panelDir,_loc3_.y,_loc3_.panelDir,2);
               }
               if(_loc3_.leftFootResId != _loc3_.rightFootResId)
               {
                  _loc2_ = DataActionControl.getInstance().getActionData("ACT_movie",-1,_loc3_.rightFootResId);
                  if(_loc2_)
                  {
                     RoleSceneEffectControl.getInstance().addEffectItem(_loc3_.rightFootResId,_loc3_.x - _loc2_.m_x * _loc3_.panelDir,_loc3_.y,_loc3_.panelDir,2);
                  }
               }
            }
         }
      }
      
      private function dealJumpDownEnd(param1:IroleData) : void
      {
         forceRemoveJumpUpAndDown(param1);
         SkillActControl.getInstance().killSkillWhenJumpDownComplete(param1);
         param1.jumpSpeedX = 0;
         doubleJump = false;
      }
      
      public function renewPlayerActId(param1:IroleData, param2:int = -1, param3:int = -1, param4:Boolean = true, param5:Boolean = true) : void
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         if(param1.id == GameData.g_id && GameData.me.curSkillID == 0)
         {
            if(param1.buffContainer && param1.buffContainer.blockKeyMove(param3))
            {
               param1.dir = 0;
            }
            else
            {
               param1.dir = MoveUtils.getDir();
            }
         }
         if(param5)
         {
            param1.panelDir = MoveUtils.getPaneldir(param1);
         }
         if(param4)
         {
            if(param2 != -1)
            {
               param1.actID = param2;
            }
            else
            {
               _loc6_ = MoveUtils.getPlayerMoveActionId(param1);
               if(_loc6_ != -1)
               {
                  _loc7_ = int(param1.actID);
                  param1.actID = _loc6_;
                  if(param1.id == GameData.me.id && param1.actID == 1 && (_loc7_ == 3 || _loc7_ == 2))
                  {
                     MessageControl.getInstance().sendMeMoveCMD();
                  }
               }
            }
         }
      }
      
      public function renewPlayerDirPanelDirActId(param1:IroleData, param2:int = -1, param3:Boolean = false, param4:int = -1, param5:Boolean = true, param6:Boolean = true) : void
      {
         if(GameData.me == null)
         {
            return;
         }
         renewPlayerActId(param1,param2,param4,param5,param6);
         if(param1.id == GameData.me.id)
         {
            MessageControl.getInstance().onMeDirPanelDirActIdChange(param3);
         }
      }
      
      public function directlySendMove(param1:IroleData) : void
      {
         if(param1.id == GameData.me.id)
         {
            MessageControl.getInstance().sendMeMoveCMD(0);
         }
      }
   }
}

