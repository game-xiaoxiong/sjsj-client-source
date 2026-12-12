package control.ai
{
   import animation.BaseTween;
   import animation.ITweenAnimation;
   import cfg.constCFG;
   import control.MessageControl;
   import control.TweenControl;
   import control.player.me.SkillMeActControl;
   import data.GameData;
   import data.IroleData;
   import data.skill.SkillData;
   import flash.events.Event;
   import flash.utils.Dictionary;
   import net.protocol.game.Send;
   import utils.MoveUtils;
   
   use namespace namespace1;
   use namespace namespace2;
   
   public class MonsterActionControl
   {
      
      public static const NORMAL_JUMP_HEIGHT:int = -150;
      
      public static const NORMAL_JUMP_TIME:int = 320;
      
      private static var g_instance:MonsterActionControl;
      
      private var jumpUpTweenDic:Dictionary = new Dictionary();
      
      private var jumpDownTweenDic:Dictionary = new Dictionary();
      
      private var m_shake:Boolean;
      
      public var doubleJump:Boolean;
      
      public function MonsterActionControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单列");
         }
      }
      
      public static function getInstance() : MonsterActionControl
      {
         if(g_instance == null)
         {
            g_instance = new MonsterActionControl();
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
         if(jumpUpTweenDic[param1.namespace1::id] && param1.namespace1::h == -150)
         {
            _loc2_ = jumpUpTweenDic[param1.namespace1::id];
            _loc2_.removeEventListener("complete",onJumpUpComplete);
            _loc2_.destroy();
            TweenControl.getInstance().removeTween(_loc2_);
            delete jumpUpTweenDic[param1.namespace1::id];
         }
         if(jumpDownTweenDic[param1.namespace1::id] && param1.namespace1::h == 0)
         {
            _loc2_ = jumpDownTweenDic[param1.namespace1::id];
            _loc2_.removeEventListener("complete",onJumpDownComplete);
            _loc2_.destroy();
            TweenControl.getInstance().removeTween(_loc2_);
            delete jumpDownTweenDic[param1.namespace1::id];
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
         if(jumpUpTweenDic[param1.namespace1::id])
         {
            _loc2_ = jumpUpTweenDic[param1.namespace1::id];
            _loc2_.removeEventListener("complete",onJumpUpComplete);
            _loc2_.destroy();
            param1.namespace2::jumpSpeedX = 0;
            TweenControl.getInstance().removeTween(_loc2_);
            delete jumpUpTweenDic[param1.namespace1::id];
         }
         if(jumpDownTweenDic[param1.namespace1::id])
         {
            _loc2_ = jumpDownTweenDic[param1.namespace1::id];
            _loc2_.removeEventListener("complete",onJumpDownComplete);
            _loc2_.destroy();
            param1.namespace2::jumpSpeedX = 0;
            TweenControl.getInstance().removeTween(_loc2_);
            delete jumpDownTweenDic[param1.namespace1::id];
         }
      }
      
      public function getJumpUpTween(param1:int) : ITweenAnimation
      {
         return jumpUpTweenDic[param1];
      }
      
      public function addJumpUporJumpDownByActId(param1:IroleData) : void
      {
         if(param1.namespace1::h == 0)
         {
            return;
         }
         if(jumpUpTweenDic[param1.namespace1::id] == null)
         {
            if(param1.namespace2::actID == 5 || param1.namespace2::actID == 35)
            {
               startJumpUp(param1,-150,320 * (1 - param1.namespace1::h / -150));
            }
         }
         if(jumpDownTweenDic[param1.namespace1::id] == null)
         {
            if(param1.namespace2::actID == 6)
            {
               startJumpDown(param1);
            }
            else if(param1.namespace2::actID > 13)
            {
               startJumpDown(param1,getJumpTime(param1.namespace1::h));
            }
         }
      }
      
      public function startJumpOnCasterSkill(param1:SkillData, param2:IroleData) : void
      {
         if(param1.isEffectByGravity == 0)
         {
            return;
         }
         if(jumpUpTweenDic[param2.namespace1::id] == null)
         {
            if(param1.actionID == 5)
            {
               startJumpUp(param2,-150,320 * (1 - param2.namespace1::h / -150));
            }
         }
         if(param2.namespace1::h == 0)
         {
            return;
         }
         if(jumpDownTweenDic[param2.namespace1::id] == null)
         {
            if(param2.namespace2::actID == 6)
            {
               startJumpDown(param2);
            }
            else if(param2.namespace2::actID > 13)
            {
               startJumpDown(param2,getJumpTime(param2.namespace1::h));
            }
         }
      }
      
      public function startJumpUpWhenSkillEnd(param1:int, param2:int, param3:IroleData) : void
      {
         if(param1 > 0)
         {
            startJumpUp(param3,param3.namespace1::h + param1,getJumpTime(param3.namespace1::h + param1),false);
         }
         else
         {
            startJumpDown(param3,getJumpTime(param3.namespace1::h));
         }
      }
      
      public function startRoleUp(param1:IroleData, param2:int = -150, param3:int = 320, param4:Boolean = true) : void
      {
         var _loc5_:BaseTween = new BaseTween();
         _loc5_.tweenType = 5;
         _loc5_.doAction = false;
         _loc5_.start(param1,"h",param1.namespace1::h,param2,param3);
         _loc5_.addEventListener("complete",onJumpUpComplete);
         TweenControl.getInstance().addTween(_loc5_);
         if((param1.namespace2::dir & 0x0A) != 0 || (param1.namespace2::dir & 8) != 0)
         {
            param1.namespace2::jumpSpeedX = param1.namespace2::speedX * param1.namespace2::panelDir;
         }
         if(param4)
         {
            param1.namespace1::h += 1;
         }
         jumpUpTweenDic[param1.namespace1::id] = _loc5_;
      }
      
      public function startRoleDown(param1:IroleData, param2:int = 320, param3:Boolean = false) : void
      {
         if(jumpUpTweenDic[param1.namespace1::id])
         {
            return;
         }
         if(param1.namespace1::h == 0)
         {
            this.dealJumpDownEnd(param1);
            return;
         }
         var _loc4_:BaseTween = new BaseTween();
         _loc4_.tweenType = 6;
         _loc4_.start(param1,"h",param1.namespace1::h,0,param2);
         _loc4_.addEventListener("complete",onJumpDownComplete);
         TweenControl.getInstance().addTween(_loc4_);
         jumpDownTweenDic[param1.namespace1::id] = _loc4_;
      }
      
      public function startJumpUp(param1:IroleData, param2:int = -150, param3:int = 320, param4:Boolean = true) : void
      {
         var _loc5_:BaseTween = new BaseTween();
         _loc5_.tweenType = 5;
         _loc5_.start(param1,"h",param1.namespace1::h,param2,param3);
         _loc5_.addEventListener("complete",onJumpUpComplete);
         TweenControl.getInstance().addTween(_loc5_);
         if(param4)
         {
            param1.namespace1::h += 1;
         }
         if(param1.namespace2::actID == 2 || param1.namespace2::actID == 1 || param1.namespace2::actID == 3 || param1.namespace2::actID == 33 || param1.namespace2::actID == 38 || param1.namespace2::actID == 50 || param1.namespace2::actID == 37 || param1.namespace2::actID == 34 || param1.namespace2::actID == 4 || param1.namespace2::actID == 32)
         {
            param1.namespace2::actID = 5;
         }
         jumpUpTweenDic[param1.namespace1::id] = _loc5_;
      }
      
      private function onJumpUpComplete(param1:Event) : void
      {
         var _loc2_:BaseTween = param1.target as BaseTween;
         var _loc3_:IroleData = _loc2_.target as IroleData;
         forceRemoveJumpUpAndDown(_loc3_);
         if(!_loc3_.beClientAI)
         {
            Send.monsterCastSkill(_loc3_.namespace1::id,10800005,int(_loc3_.namespace1::x),int(_loc3_.namespace1::y),_loc3_.namespace2::panelDir,int(_loc3_.namespace1::x),int(_loc3_.namespace1::y));
         }
         if(_loc2_.doAction)
         {
            startJumpDown(_loc3_,getJumpTime(_loc3_.namespace1::h));
         }
      }
      
      public function startJumpDown(param1:IroleData, param2:int = 320, param3:Boolean = false) : void
      {
         if(jumpUpTweenDic[param1.namespace1::id])
         {
            return;
         }
         if(param1.namespace2::actID == 5 || param1.namespace2::actID == 35)
         {
            param1.namespace2::actID = 6;
         }
         if(param1.namespace1::h == 0)
         {
            this.dealJumpDownEnd(param1);
            return;
         }
         m_shake = param3;
         var _loc4_:BaseTween = new BaseTween();
         _loc4_.tweenType = 6;
         _loc4_.start(param1,"h",param1.namespace1::h,0,param2);
         _loc4_.addEventListener("complete",onJumpDownComplete);
         TweenControl.getInstance().addTween(_loc4_);
         jumpDownTweenDic[param1.namespace1::id] = _loc4_;
      }
      
      private function onJumpDownComplete(param1:Event) : void
      {
         var _loc3_:BaseTween = param1.target as BaseTween;
         TweenControl.getInstance().removeTween(_loc3_);
         var _loc2_:IroleData = _loc3_.target as IroleData;
         this.dealJumpDownEnd(_loc2_);
      }
      
      private function dealJumpDownEnd(param1:IroleData) : void
      {
         forceRemoveJumpUpAndDown(param1);
         this.renewPlayerDirPanelDirActId(param1);
         param1.namespace2::jumpSpeedX = 0;
         param1.namespace2::actID = 1;
      }
      
      public function renewPlayerActId(param1:IroleData, param2:int = -1, param3:int = -1, param4:Boolean = true, param5:Boolean = true) : void
      {
         var _loc6_:int = 0;
         if(param5)
         {
            param1.namespace2::panelDir = MoveUtils.getPaneldir(param1);
         }
         if(param4)
         {
            if(param2 != -1)
            {
               param1.namespace2::actID = param2;
            }
            else
            {
               _loc6_ = MoveUtils.getPlayerMoveActionId(param1);
               if(_loc6_ != -1)
               {
                  param1.namespace2::actID = _loc6_;
               }
            }
         }
      }
      
      public function renewPlayerDirPanelDirActId(param1:IroleData, param2:int = -1, param3:Boolean = false, param4:int = -1, param5:Boolean = true, param6:Boolean = true) : void
      {
         if(param1 == null)
         {
            return;
         }
         param6 = false;
         renewPlayerActId(param1,param2,param4,param5,param6);
      }
      
      public function directlySendMove(param1:IroleData) : void
      {
         if(param1.namespace1::id == GameData.me.id)
         {
            MessageControl.getInstance().sendMeMoveCMD(0);
         }
      }
   }
}

namespace namespace1 = "data:IDisplayData";
namespace namespace2 = "data:IroleData";
