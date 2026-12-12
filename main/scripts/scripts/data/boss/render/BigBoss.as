package data.boss.render
{
   import animation.ITween;
   import control.TweenControl;
   import data.boss.BossConfig;
   import data.boss.config.BigBossAction;
   import data.boss.config.BigBossSkill;
   import event.BigBossEvent;
   import flash.events.EventDispatcher;
   
   public class BigBoss extends EventDispatcher implements ITween
   {
      
      private var m_partList:Array;
      
      private var m_partCount:int;
      
      private var m_commandMon:int;
      
      private var m_curSkill:BigBossSkill;
      
      private var m_skillStatus:int;
      
      private var m_isPrepare:Boolean;
      
      private var m_skillList:Array;
      
      private var m_skillIndex:int;
      
      private var m_actionList:Array;
      
      private var m_timer:int;
      
      public function BigBoss(param1:int)
      {
         super();
         m_commandMon = param1;
         initData();
      }
      
      public function get commandMon() : int
      {
         return m_commandMon;
      }
      
      private function initData() : void
      {
         m_partList = [];
      }
      
      public function addBossPart(param1:int, param2:BigBossPart) : void
      {
         if(!m_partList[param1])
         {
            m_partList[param1] = param2;
            m_partCount = m_partCount + 1;
         }
      }
      
      public function removeBossPart(param1:int) : void
      {
         var _loc2_:BigBossPart = m_partList[param1];
         if(_loc2_)
         {
            delete m_partList[param1];
            m_partCount = m_partCount - 1;
            if(m_partCount <= 0)
            {
               this.dispatchEvent(new BigBossEvent("BossDead"));
            }
            else
            {
               m_curSkill = null;
               m_skillStatus = 0;
               m_isPrepare = false;
               TweenControl.getInstance().removeTween(this);
               for each(var _loc3_:BigBossPart in m_partList)
               {
                  _loc3_.playAction(_loc3_.getDefaultAction(),1);
               }
            }
         }
      }
      
      public function playBossSkill(param1:int, param2:Boolean = false) : void
      {
         m_curSkill = BossConfig.getInstance().getSkillInfo(param1);
         if(!m_curSkill)
         {
            return;
         }
         m_skillStatus = 1;
         m_isPrepare = param2;
         this.playSkillOfCurState();
      }
      
      public function releaseSkillFromServer(param1:int) : void
      {
         if(!m_curSkill)
         {
            return;
         }
         if(m_curSkill.skillId != param1)
         {
            this.playBossSkill(param1);
            return;
         }
         m_skillStatus = 2;
         this.playSkillOfCurState();
      }
      
      private function playSkillOfCurState() : void
      {
         switch(m_skillStatus - 1)
         {
            case 0:
               m_skillList = m_curSkill.prepareList;
               break;
            case 1:
               m_skillList = m_curSkill.releaseList;
         }
         if(m_skillList.length <= 0)
         {
            endSkillPart();
            return;
         }
         m_skillIndex = -1;
         if(!this.playNextSkill())
         {
            endSkillPart();
         }
      }
      
      private function endSkillPart() : void
      {
         switch(m_skillStatus - 1)
         {
            case 0:
               if(m_isPrepare)
               {
                  TweenControl.getInstance().removeTween(this);
               }
               else
               {
                  m_skillStatus = m_skillStatus + 1;
                  this.playSkillOfCurState();
               }
               break;
            case 1:
               m_curSkill = null;
               TweenControl.getInstance().removeTween(this);
         }
      }
      
      private function playNextSkill() : Boolean
      {
         var _loc1_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:BigBossAction = null;
         var _loc3_:BigBossPart = null;
         m_skillIndex = m_skillIndex + 1;
         m_actionList = m_skillList[m_skillIndex];
         if(!m_actionList || m_actionList[0] <= 0)
         {
            return false;
         }
         TweenControl.getInstance().addTween(this);
         _loc1_ = 1;
         while(_loc1_ < m_actionList.length)
         {
            _loc4_ = int(m_actionList[_loc1_]);
            _loc2_ = BossConfig.getInstance().getAction(_loc4_);
            if(_loc2_)
            {
               _loc2_.skillPlaySpeed = (_loc2_.endTime - _loc2_.beginTime) / m_actionList[0];
               _loc3_ = m_partList[_loc2_.monId];
               if(_loc3_)
               {
                  _loc3_.changeAction(_loc4_,true);
               }
            }
            _loc1_++;
         }
         return true;
      }
      
      private function endSkillAction() : void
      {
         m_timer = 0;
         if(!playNextSkill())
         {
            endSkillPart();
         }
      }
      
      public function refresh(param1:int) : void
      {
         if(!m_actionList)
         {
            return;
         }
         m_timer += param1;
         if(m_timer > m_actionList[0])
         {
            this.endSkillAction();
         }
         for each(var _loc2_:BigBossPart in m_partList)
         {
            _loc2_.refresh(param1);
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
         m_partList = null;
         m_skillList = null;
         m_actionList = null;
         m_curSkill = null;
         TweenControl.getInstance().removeTween(this);
      }
   }
}

