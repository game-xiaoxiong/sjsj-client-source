package control.player.me
{
   import control.KeyControl;
   import control.hurt.HurtActControl;
   import control.player.ActionControl;
   import control.player.RolePlayerControl;
   import control.skill.SkillActControl;
   import data.GameData;
   import data.IroleData;
   import data.skill.SkillData;
   import render.role.Player;
   
   public class KeyMoveMeControl
   {
      
      private static var g_instance:KeyMoveMeControl;
      
      private var m_isStop:Boolean;
      
      public function KeyMoveMeControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单列");
         }
      }
      
      public static function getInstance() : KeyMoveMeControl
      {
         if(g_instance == null)
         {
            g_instance = new KeyMoveMeControl();
         }
         return g_instance;
      }
      
      public function stop() : void
      {
         m_isStop = true;
         if(GameData.me.buffContainer && GameData.me.buffContainer.blockKeyMove(-1))
         {
            return;
         }
         stopMeIfNotAutoWalking();
      }
      
      public function resume() : void
      {
         m_isStop = false;
      }
      
      public function keyToStartJump(param1:int) : void
      {
         if(param1 != KeyControl.gJump_Code)
         {
            return;
         }
         if(m_isStop)
         {
            return;
         }
         if(KeyControl.state[KeyControl.gJump_Code])
         {
            return;
         }
         var _loc2_:IroleData = GameData.me;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:Boolean = SkillMeActControl.getInstance().checkStiffKeyCode(param1);
         if(_loc2_.actID != 33 && _loc2_.actID != 32 && _loc2_.actID != 3 && _loc2_.actID != 37 && _loc2_.actID != 34 && _loc2_.actID != 33 && _loc2_.actID != 38 && _loc2_.actID != 1 && _loc2_.actID != 4 && _loc2_.actID != 50 && _loc2_.actID != 2 && !SkillActControl.getInstance().isPrepareSkill && !GameData.me.jump && _loc2_.actID != 40)
         {
            if(GameData.me.soulID != 10060)
            {
               if(GameData.me.soulID == 10188 || GameData.me.soulID == 10301 || GameData.me.soulID == 10191 || GameData.me.soulID == 10211 || GameData.me.soulID == 10504)
               {
                  checkJumpReleaseSkill(_loc2_);
               }
               if(!_loc3_)
               {
                  return;
               }
            }
            else if(_loc2_.actID == 6 && _loc2_.actID != 19)
            {
               jumpDouble();
            }
            else if(!_loc3_)
            {
               return;
            }
         }
         if(_loc2_.h != 0 && !_loc2_.isChangeHeight)
         {
            return;
         }
         if(_loc2_.buffContainer && _loc2_.buffContainer.blockJump())
         {
            return;
         }
         if(checkJumpReleaseSkill(_loc2_))
         {
            return;
         }
         if(GameData.me.soulID != 10504)
         {
            ActionControl.getInstance().startJumpUp(_loc2_);
            if(GameData.me.jump)
            {
               ActionControl.getInstance().renewPlayerDirPanelDirActId(_loc2_,5);
            }
         }
         ActionControl.getInstance().renewPlayerDirPanelDirActId(_loc2_);
      }
      
      private function checkJumpReleaseSkill(param1:IroleData) : Boolean
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc2_:SkillData = null;
         var _loc5_:Player = null;
         if(param1.buffContainer)
         {
            _loc3_ = param1.buffContainer.checkExitChangeJumpToSkillBuff();
            if(_loc3_ && _loc3_.length > 0)
            {
               _loc4_ = 0;
               while(_loc4_ < _loc3_.length)
               {
                  _loc2_ = GameData.g_skillAll.getSkill(_loc3_[_loc4_]);
                  if(_loc2_)
                  {
                     if(!_loc2_.prevSkill || _loc2_.prevSkill.length == 0 || _loc2_.prevSkill.indexOf(GameData.me.curSkillID) >= 0)
                     {
                        _loc5_ = RolePlayerControl.getInstance().getPlayer(GameData.me.id) as Player;
                        if(!(GameData.me.soulID == 10504 && (_loc2_.prevAction.indexOf(GameData.me.actID) < 0 || !_loc5_.checkDstiffFrame())))
                        {
                           _loc2_.coolTime = 0;
                           if(_loc2_.type == 15)
                           {
                              return SkillMeActControl.getInstance().castMoveToBuffOtherSkill(_loc2_,null,0);
                           }
                           SkillMeActControl.getInstance().releaseSkill(_loc2_);
                           return true;
                        }
                     }
                  }
                  _loc4_++;
               }
            }
         }
         return false;
      }
      
      public function jumpDouble() : void
      {
         if(!ActionControl.getInstance().doubleJump)
         {
            GameData.me.actID = 19;
            ActionControl.getInstance().doubleJump = true;
            ActionControl.getInstance().stopJumpUpOrDnow(GameData.me.id);
            ActionControl.getInstance().renewPlayerDirPanelDirActId(GameData.me);
         }
      }
      
      public function onKeyUp(param1:int) : void
      {
         key4DirectionMovePlayer(param1);
      }
      
      public function key4DirectionMovePlayer(param1:int) : void
      {
         var _loc4_:Player = null;
         if(m_isStop)
         {
            return;
         }
         var _loc3_:int = -1;
         var _loc2_:IroleData = GameData.me;
         if(_loc2_)
         {
            if(param1 != KeyControl.gMoveDownCode && param1 != KeyControl.gMoveLeftCode && param1 != KeyControl.gMoveRightCode && param1 != KeyControl.gMoveUpCode)
            {
               return;
            }
            if(HurtActControl.getInstance().isHurting(_loc2_))
            {
               return;
            }
            if(_loc2_.curSkillID != 0)
            {
               _loc4_ = RolePlayerControl.getInstance().getPlayer(GameData.me.id) as Player;
               if(!(_loc4_ && _loc4_.checkdRunFrame()))
               {
                  return;
               }
               _loc3_ = 3;
            }
            if(_loc2_.isDead)
            {
               return;
            }
            ActionControl.getInstance().renewPlayerDirPanelDirActId(_loc2_,_loc3_,false,param1);
         }
      }
      
      public function stopMeIfNotAutoWalking() : void
      {
         if(GameData.me)
         {
            forceStopMeEventIfAutoWalking();
         }
      }
      
      public function forceStopMeEventIfAutoWalking() : void
      {
         if(GameData.me)
         {
            stopMe();
         }
      }
      
      public function stopMe() : void
      {
         if(GameData.me)
         {
            KeyControl.clearKeys();
            GameData.me.dir = 0;
            ActionControl.getInstance().renewPlayerDirPanelDirActId(GameData.me,-1,true);
         }
      }
      
      public function stopMeDirectly() : void
      {
         if(GameData.me)
         {
            GameData.me.dir = 0;
            ActionControl.getInstance().renewPlayerDirPanelDirActId(GameData.me,1,true);
         }
      }
   }
}

