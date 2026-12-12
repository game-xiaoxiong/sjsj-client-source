package control.pass.passType
{
   import cfg.Global;
   import control.DelayManage;
   import control.events.DataRoleEvent;
   import control.player.RoleMonsterControl;
   import control.sceneAnimation.SceneAnimationControl;
   import data.GameData;
   import data.MonsterData;
   import data.passData.PassData;
   import data.passData.specialEvent.SpecialEventProtect;
   import event.GameEvent;
   import render.role.Monster;
   import ui.prompt.PromptControl;
   
   public class PassTypeProtect extends AbsPassType
   {
      
      private var m_protect:SpecialShowProtect = new SpecialShowProtect();
      
      private var m_protectId:int;
      
      private var m_hasShowDangerous:Boolean;
      
      private var m_protectedNPC:MonsterData;
      
      public function PassTypeProtect(param1:PassData)
      {
         super(param1);
      }
      
      override public function initType() : void
      {
         this.addSpecialEventListener(7,onMonsterReach);
         this.addSpecialEventListener(8,onReceiveParam);
         m_protect.show();
         if(this.m_cachePassData && this.m_cachePassData.specialEventArr && this.m_cachePassData.specialEventArr[1])
         {
            Global.g_LocalEvents.addEventListener("PASS_ADD_MONSTER",onAddMonster);
         }
      }
      
      private function onAddMonster(param1:GameEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:MonsterData = null;
         var _loc4_:Monster = null;
         if(this.m_cachePassData && this.m_cachePassData.specialEventArr && this.m_cachePassData.specialEventArr[1])
         {
            _loc2_ = int((this.m_cachePassData.specialEventArr[1] as SpecialEventProtect).npcId);
            _loc3_ = GameData.g_monsterList.getMonster(int(param1.Parameter));
            if(_loc3_ && _loc3_.classID == _loc2_)
            {
               this.m_protectedNPC = _loc3_;
               m_protect.playProtect();
               m_protectedNPC.addEventListener(DataRoleEvent.CHANGE_HP,onNPCChangeHP);
               _loc4_ = RoleMonsterControl.getInstance().getMonster(m_protectedNPC.id) as Monster;
               if(_loc4_)
               {
                  _loc4_.showHPBar = true;
               }
            }
         }
      }
      
      public function addNPC(param1:int) : void
      {
         var _loc3_:Monster = null;
         var _loc2_:MonsterData = GameData.g_monsterList.getMonsterByType(param1);
         if(_loc2_)
         {
            m_protectedNPC = _loc2_;
            m_protect.playProtect();
            m_protectedNPC.addEventListener(DataRoleEvent.CHANGE_HP,onNPCChangeHP);
            _loc3_ = RoleMonsterControl.getInstance().getMonster(m_protectedNPC.id) as Monster;
            if(_loc3_)
            {
               _loc3_.showHPBar = true;
            }
         }
      }
      
      private function onNPCChangeHP(param1:DataRoleEvent) : void
      {
         var _loc2_:int = 0;
         if(!this.m_hasShowDangerous)
         {
            _loc2_ = this.m_protectedNPC.HP * 100 / this.m_protectedNPC.maxHP;
            if(_loc2_ <= 40 && _loc2_ > 0)
            {
               m_hasShowDangerous = true;
               this.m_protect.playDangerous();
            }
         }
      }
      
      private function onReceiveParam(param1:Array) : void
      {
         var _loc2_:int = int((this.m_cachePassData.specialEventArr[1] as SpecialEventProtect).npcId);
         this.addNPC(_loc2_);
      }
      
      private function onMonsterReach(param1:Array) : void
      {
         var _loc4_:int = int(param1[0]);
         var _loc3_:int = int(param1[1]);
         var _loc2_:int = int(param1[2]);
         if(_loc2_ != -1)
         {
            if(_loc2_ == 1)
            {
               PromptControl.getInstance().autoDestroyText("NPC死太多了，你赢了");
            }
            else if(_loc2_ == 0)
            {
               DelayManage.getInstance().doDelay(1000,SceneAnimationControl.getInstance().addFailSlowDown);
               this.delayLeavePass();
            }
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
         if(m_protect)
         {
            this.m_protect.hide();
            this.m_protect = null;
         }
         if(m_protectedNPC)
         {
            m_protectedNPC.removeEventListener(DataRoleEvent.CHANGE_HP,onNPCChangeHP);
         }
         Global.g_LocalEvents.removeEventListener("PASS_ADD_MONSTER",onAddMonster);
         m_hasShowDangerous = false;
      }
   }
}

