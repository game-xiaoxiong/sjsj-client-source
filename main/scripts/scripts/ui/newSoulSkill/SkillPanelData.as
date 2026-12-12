package ui.newSoulSkill
{
   import data.GameData;
   import data.skill.SkillData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import func.orbment.OrbmentModule;
   import ui.soul.passiveSkill.PassiveSkillControl;
   
   public class SkillPanelData
   {
      
      private var m_isOpen:Boolean;
      
      private var m_slotId:int;
      
      private var m_hasMask:Boolean;
      
      private var m_changeId:int;
      
      private var m_enhanceSkillSlot:int = 1;
      
      public function SkillPanelData()
      {
         super();
      }
      
      public function set isOpen(param1:Boolean) : void
      {
         this.m_isOpen = param1;
         if(!this.m_isOpen)
         {
            this.m_hasMask = false;
         }
      }
      
      public function get isOpen() : Boolean
      {
         return this.m_isOpen;
      }
      
      public function set slot(param1:int) : void
      {
         m_slotId = param1;
         var _loc2_:SoulSlotData = SoulModel.getInstance().getSoul(m_slotId);
         if(_loc2_ && !_loc2_.ball.hasGetOrbmentInfo)
         {
            OrbmentModule.getInstance().requestOrbmentInfo(m_slotId);
         }
      }
      
      public function get slot() : int
      {
         return this.m_slotId;
      }
      
      public function set hasMask(param1:Boolean) : void
      {
         this.m_hasMask = param1;
      }
      
      public function get hasMask() : Boolean
      {
         return this.m_hasMask;
      }
      
      public function set changeId(param1:int) : void
      {
         m_changeId = param1;
      }
      
      public function get changeId() : int
      {
         return this.m_changeId;
      }
      
      public function set enhanceSkillSlot(param1:int) : void
      {
         m_enhanceSkillSlot = param1;
      }
      
      public function get enhanceSkillSlot() : int
      {
         return this.m_enhanceSkillSlot;
      }
      
      public function getSkillByIndex(param1:int) : SkillData
      {
         var _loc4_:SoulSlotData = null;
         var _loc3_:SoulSlotXmlData = null;
         var _loc2_:int = 0;
         _loc4_ = SoulModel.getInstance().getSoul(m_slotId);
         if(!_loc4_)
         {
            return null;
         }
         if(param1 == 1)
         {
            _loc2_ = int(_loc4_.ball.soulBallSkillArr[0]);
         }
         else if(param1 == 2)
         {
            _loc2_ = int(_loc4_.ball.soulBallSkillArr[1]);
         }
         else if(param1 > 2 && param1 <= 8)
         {
            _loc2_ = int(_loc4_.ball.soulBallActiveSkill[param1 - 3]);
         }
         else
         {
            if(!(param1 > 8 && param1 <= 16))
            {
               return null;
            }
            _loc2_ = int(_loc4_.ball.soulBallPassiveSkill[param1 - 9]);
            if(param1 == 16)
            {
               _loc3_ = SoulModel.getInstance().getAttrKeyBox().getValue(_loc4_.itemId);
               if(_loc3_)
               {
                  if(_loc3_.awakeType == 2)
                  {
                     if(_loc4_.ball.deityWeaponPassiveSkillId == 0)
                     {
                        if(PassiveSkillControl.getInstance().getPassiveSkillId() > 0)
                        {
                           _loc2_ = PassiveSkillControl.getInstance().getPassiveSkillId();
                        }
                     }
                  }
                  else if(_loc3_.awakeType == 3)
                  {
                     if(_loc4_.ball.quality != 4)
                     {
                        _loc2_ = 0;
                     }
                  }
                  else if(_loc3_.awakeSkill && _loc3_.awakeSkill > 0)
                  {
                     if(_loc4_.ball.awakeLevel < 0 || _loc3_.awakeMode == 1)
                     {
                        if(_loc4_.ball.quality == 4 && _loc3_.itemId == 10045)
                        {
                           _loc2_ = 30104501;
                        }
                        else if(_loc3_.itemId == 10012)
                        {
                           _loc2_ = int(_loc3_.passiveSkills[7]);
                        }
                        else
                        {
                           _loc2_ = 0;
                        }
                     }
                  }
               }
            }
         }
         return GameData.g_skillAll.getSkill(_loc2_);
      }
      
      public function getQuickKeySkillByIndex(param1:int) : SkillData
      {
         var _loc3_:SoulSlotData = null;
         var _loc2_:int = 0;
         _loc3_ = SoulModel.getInstance().getSoul(m_slotId);
         if(!_loc3_)
         {
            return null;
         }
         _loc2_ = int(_loc3_.ball.soulBallSkillArr[param1 - 1]);
         return GameData.g_skillAll.getSkill(_loc2_);
      }
      
      public function getSoulSlotData() : SoulSlotData
      {
         return SoulModel.getInstance().getSoul(m_slotId);
      }
      
      public function getNormalAttack() : SkillData
      {
         return this.getSkillByIndex(1);
      }
   }
}

