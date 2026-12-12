package ui.shortcut.grid
{
   import cfg.Global;
   import data.AbsIconData;
   import data.GameData;
   import data.PlayerData;
   import data.skill.SkillData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotXmlData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import uiComponent.grid.F_GridQuick;
   import utils.ColorTool;
   
   public class GridShortCut extends F_GridQuick
   {
      
      private var m_pdata:PlayerData;
      
      private var m_needMp:Number;
      
      private var m_extraConsume:Array;
      
      private var m_canUse:Boolean = true;
      
      private var m_isChange:Boolean;
      
      private var m_buffLimit:Boolean = false;
      
      private var m_curKeyBox:int = 0;
      
      private var costMode:int = 0;
      
      public function GridShortCut(param1:int, param2:MovieClip)
      {
         super(param1,param2);
         initData();
      }
      
      private function initData() : void
      {
         m_pdata = GameData.me;
         Global.g_LocalEvents.addEventListener("UPDATE_MEATTR_NOWMP",onMpChange);
         Global.g_LocalEvents.addEventListener("BUFF_RELEASE_EXTRA_SKILL",limitReleaseSkill);
         Global.g_LocalEvents.addEventListener("UPDATE_MEATTR_NOWHP",onHPChange);
      }
      
      private function onMpChange(param1:LocalEvent) : void
      {
         var _loc4_:Array = null;
         if(costMode == 1)
         {
            return;
         }
         m_isChange = false;
         var _loc3_:Number = 1;
         var _loc2_:Boolean = false;
         if(GameData.me.buffContainer)
         {
            _loc4_ = GameData.me.buffContainer.skillLessCost;
            if(_loc4_[0] != null)
            {
               _loc3_ = Number(_loc4_[0]);
            }
            if(_loc4_[10] == 1)
            {
               _loc2_ = true;
            }
         }
         if(Math.ceil(m_needMp * _loc3_) > m_pdata.MP || this.checkExtraConsume())
         {
            if(m_canUse == true)
            {
               m_canUse = false;
               m_isChange = true;
            }
         }
         else if(m_canUse == false)
         {
            m_canUse = true;
            m_isChange = true;
         }
         if(m_isChange && !m_buffLimit)
         {
            if(m_canUse == false)
            {
               m_grid.filters = ColorTool.FILTER_GREY_COLOR;
            }
            else
            {
               m_grid.filters = [];
            }
         }
      }
      
      private function onHPChange(param1:LocalEvent) : void
      {
         if(costMode != 1)
         {
            return;
         }
         m_isChange = false;
         if(Math.ceil(m_needMp / 10000 * m_pdata.maxHP) > m_pdata.HP)
         {
            if(m_canUse == true)
            {
               m_canUse = false;
               m_isChange = true;
            }
         }
         else if(m_canUse == false)
         {
            m_canUse = true;
            m_isChange = true;
         }
         if(m_isChange && !m_buffLimit)
         {
            if(m_canUse == false)
            {
               m_grid.filters = ColorTool.FILTER_GREY_COLOR;
            }
            else
            {
               m_grid.filters = [];
            }
         }
      }
      
      private function limitReleaseSkill(param1:LocalEvent) : void
      {
         m_buffLimit = param1.Parameter;
         if(m_buffLimit)
         {
            m_grid.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else if(m_canUse)
         {
            m_grid.filters = [];
         }
      }
      
      private function checkExtraConsume() : Boolean
      {
         if(this.m_extraConsume && this.m_extraConsume.length > 0)
         {
            switch(this.m_extraConsume[0])
            {
               case 1:
                  if(m_pdata.arrowCount < this.m_extraConsume[1])
                  {
                     return true;
                  }
                  break;
               case 2:
                  if(m_pdata.HP / m_pdata.maxHP < this.m_extraConsume[1])
                  {
                     return true;
                  }
            }
         }
         return false;
      }
      
      override public function addOrUpdateIcon(param1:AbsIconData, param2:int = 1, param3:Boolean = true) : void
      {
         var _loc4_:SoulSlotXmlData = SoulModel.getInstance().getAttrKeyBox().getValue(GameData.me.soulID);
         costMode = 0;
         if(_loc4_ && _loc4_.mpMode == 2)
         {
            costMode = 1;
         }
         super.addOrUpdateIcon(param1,param2,param3);
         if(param1 is SkillData)
         {
            m_needMp = (param1 as SkillData).consumeMP;
            m_extraConsume = (param1 as SkillData).extraConsume;
            m_curKeyBox = (param1 as SkillData).group;
            if(m_curKeyBox < 2 || m_curKeyBox > 4)
            {
               m_curKeyBox = 0;
            }
            if((param1 as SkillData).consumeType == 7)
            {
               costMode = 1;
            }
         }
         else
         {
            m_needMp = 0;
            m_extraConsume = null;
            m_curKeyBox = 0;
         }
         onMpChange(null);
      }
   }
}

