package ui.profile.base
{
   import cfg.Global;
   import data.IroleData;
   import data.RoleData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import uiComponent.ProgressBar.F_progressBar;
   import wx.core.UIComponent;
   
   public class AbsPKTraveler extends UIComponent
   {
      
      private var m_mcView:MovieClip;
      
      private var m_ShieldProgress:F_progressBar;
      
      private var m_RevengeProgress:F_progressBar;
      
      private var m_mcNone:MovieClip;
      
      private var m_iRoleData:RoleData;
      
      private var m_bIsLeft:Boolean;
      
      private var m_iShieldSkillTime:int;
      
      private var m_iRevengeTime:int;
      
      private var m_vecMcMovie:Vector.<MovieClip>;
      
      public function AbsPKTraveler(param1:Boolean)
      {
         m_bIsLeft = param1;
         super();
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:int = 0;
         super.createChildren();
         this.m_mcView = Global.g_ResourcesManager.getResForDisObj("SJ_PKView_Traveler") as MovieClip;
         addElement(m_mcView);
         m_ShieldProgress = new F_progressBar(m_mcView["fla_mcShieldProgress"]);
         m_ShieldProgress.maxValue = 100;
         m_RevengeProgress = new F_progressBar(m_mcView["fla_mcRevengeProgress"]);
         m_RevengeProgress.maxValue = 100;
         m_mcNone = m_mcView["fla_mcNone"];
         if(m_iRoleData)
         {
            updateTraveler(m_iRoleData);
         }
         if(m_bIsLeft)
         {
            m_mcNone["fla_mcTxt"].scaleX = -1;
            m_mcNone["fla_mcTxt"].x += 18;
         }
         m_vecMcMovie = new Vector.<MovieClip>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_vecMcMovie.push(m_mcView["fla_mcMovie" + _loc1_]);
            m_vecMcMovie[_loc1_].stop();
            m_vecMcMovie[_loc1_].mouseChildren = false;
            m_vecMcMovie[_loc1_].mouseEnabled = false;
            m_vecMcMovie[_loc1_].visible = false;
            _loc1_++;
         }
         Global.g_LocalEvents.addEventListener("CHANGE_TRAVELER",onTravelChange);
         Global.g_LocalEvents.addEventListener("CHANGE_TRAVELER_REVENGE",onTravelRevengeChange);
      }
      
      public function updateTraveler(param1:IroleData) : void
      {
         var _loc2_:int = 0;
         m_iRoleData = param1 as RoleData;
         if(m_iRoleData == null)
         {
            return;
         }
         if(m_mcView == null)
         {
            return;
         }
         onHide();
         m_mcView.visible = true;
         if(m_iRoleData.iShieldStatus > 0)
         {
            m_RevengeProgress.visible = false;
            if(m_iRoleData.iShieldStatus == 4)
            {
               if(m_iShieldSkillTime < 0)
               {
                  m_ShieldProgress.visible = false;
                  m_mcNone.visible = true;
               }
               else
               {
                  m_ShieldProgress.visible = true;
                  m_mcNone.visible = false;
               }
            }
            else
            {
               m_ShieldProgress.visible = true;
               m_ShieldProgress.nowValue = m_iRoleData.iShieldVal;
               m_mcNone.visible = false;
               if(m_iRoleData.iShieldVal >= 50)
               {
                  m_vecMcMovie[1].visible = true;
                  m_vecMcMovie[1].play();
               }
               else
               {
                  m_vecMcMovie[0].visible = true;
                  m_vecMcMovie[0].play();
               }
            }
            return;
         }
         if(m_iRoleData.iRevengeStatus > 0)
         {
            if(m_iRoleData.iRevengeStatus == 3)
            {
               if(m_iRoleData.buffContainer && m_iRoleData.buffContainer.getBuffById(420001))
               {
                  m_vecMcMovie[2].visible = true;
                  m_vecMcMovie[2].play();
                  m_ShieldProgress.visible = false;
                  m_RevengeProgress.visible = true;
                  m_RevengeProgress.nowValue = m_iRoleData.iRevenVal;
                  m_mcNone.visible = false;
               }
               else
               {
                  m_ShieldProgress.visible = false;
                  m_RevengeProgress.visible = false;
                  m_mcNone.visible = true;
               }
            }
            else
            {
               m_ShieldProgress.visible = false;
               m_RevengeProgress.visible = true;
               m_RevengeProgress.nowValue = m_iRoleData.iRevenVal;
               m_mcNone.visible = false;
            }
            return;
         }
         m_RevengeProgress.visible = false;
         m_ShieldProgress.visible = false;
         m_mcNone.visible = true;
         m_mcView.visible = false;
      }
      
      public function onHide() : void
      {
         if(m_vecMcMovie == null)
         {
            return;
         }
         for each(var _loc1_:MovieClip in m_vecMcMovie)
         {
            _loc1_.stop();
            _loc1_.visible = false;
         }
      }
      
      public function refresh(param1:int) : void
      {
         if(m_iRoleData && !m_iRoleData.isDead && m_iRoleData.iShieldStatus == 4)
         {
            m_iShieldSkillTime -= param1;
            if(m_iShieldSkillTime < 0)
            {
               m_ShieldProgress.visible = false;
               m_mcNone.visible = true;
            }
            else
            {
               m_ShieldProgress.nowValue = int(m_iShieldSkillTime / 200);
               m_ShieldProgress.visible = true;
               m_mcNone.visible = false;
            }
         }
         if(m_iRoleData && !m_iRoleData.isDead && m_iRoleData.iRevengeStatus == 3)
         {
            m_iRevengeTime -= param1;
            if(m_iRevengeTime < 0)
            {
               m_RevengeProgress.visible = false;
               m_mcNone.visible = true;
            }
            else
            {
               m_RevengeProgress.nowValue = int(m_iRevengeTime / 200);
               m_RevengeProgress.visible = true;
               m_mcNone.visible = false;
            }
         }
      }
      
      private function onTravelChange(param1:LocalEvent) : void
      {
         var _loc2_:RoleData = param1.Parameter as RoleData;
         if(_loc2_ && m_iRoleData)
         {
            if(_loc2_.id == m_iRoleData.id)
            {
               m_iShieldSkillTime = 20000;
            }
         }
      }
      
      private function onTravelRevengeChange(param1:LocalEvent) : void
      {
         var _loc2_:RoleData = param1.Parameter as RoleData;
         if(_loc2_ && m_iRoleData)
         {
            if(_loc2_.id == m_iRoleData.id)
            {
               m_iRevengeTime = 20000;
            }
         }
      }
   }
}

