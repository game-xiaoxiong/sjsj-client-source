package ui.mainUI.base
{
   import data.GameData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import module.StaticModule;
   import ui.soul.SoulControl;
   import uiComponent.grid.F_gridSoulWithLevel;
   
   public class F_gridSoulWithBtn extends F_gridSoulWithLevel
   {
      
      private var m_fightIcon:MovieClip;
      
      private var m_mcVeteran:MovieClip;
      
      private var m_state:int;
      
      private var m_isOpen:Boolean = true;
      
      public function F_gridSoulWithBtn(param1:MovieClip, param2:Boolean = true)
      {
         m_isOpen = param2;
         super(param1);
      }
      
      override protected function initUI() : void
      {
         super.initUI();
         m_state = 1;
         m_fightIcon = m_grid["fla_mcFightIcon"];
         m_mcVeteran = m_grid["fla_mcVeteran"];
         if(m_mcVeteran)
         {
            this.m_mcVeteran.visible = false;
         }
         addDisObjectEventListener("click",onMouseClickHandler);
         resetGridState(m_state);
      }
      
      override public function update(param1:SoulSlotData) : void
      {
         if(!param1 || !param1.ball)
         {
            clear();
            return;
         }
         super.update(param1);
         resetGridState(m_state);
      }
      
      public function resetGridState(param1:int) : void
      {
         m_state = param1;
         m_state = 1;
         if(!m_isOpen)
         {
            return;
         }
         if(this.m_mcVeteran)
         {
            this.m_mcVeteran.visible = false;
         }
         if(m_state == 1)
         {
            if(m_isEmpty == true)
            {
               m_fightIcon.visible = false;
            }
            else
            {
               if(GameData.me.slotID == m_slotId)
               {
                  m_fightIcon.visible = GameData.g_isClassicMode;
               }
               else
               {
                  m_fightIcon.visible = false;
               }
               if((this.data as SoulSlotData).ball.veteranSoulLimitTime > 0)
               {
                  if(this.m_mcVeteran)
                  {
                     this.m_mcVeteran.visible = true;
                  }
               }
            }
         }
      }
      
      override public function clear() : void
      {
         super.clear();
         resetGridState(m_state);
      }
      
      private function onFightBtnClick(param1:MouseEvent) : void
      {
      }
      
      private function onSummonBtnClick(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         StaticModule.BackPackModule.openPanel();
      }
      
      private function onSealBtnClick(param1:MouseEvent) : void
      {
      }
      
      private function onMouseClickHandler(param1:MouseEvent) : void
      {
         if(param1.target is SimpleButton)
         {
            return;
         }
         if(m_isEmpty)
         {
            return;
         }
         if(m_isOpen)
         {
            SoulModel.getInstance().curShowSoul = m_data;
            SoulControl.getInstance().openPanel();
         }
      }
   }
}

