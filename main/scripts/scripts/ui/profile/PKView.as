package ui.profile
{
   import cfg.Global;
   import control.TweenControl;
   import control.data.DataMonsterControl;
   import data.GameData;
   import data.IroleData;
   import data.PlayerData;
   import data.map.MonsterInfo;
   import flash.display.MovieClip;
   import ui.profile.base.AbsPKProfile;
   import ui.room.PKKing.PKKingControl;
   import wx.core.UIComponent;
   
   public class PKView extends UIComponent
   {
      
      public static const MODE_HUNTER_SOUL:int = 1;
      
      public static const MODE_PK_LEFT:int = 2;
      
      public static const MODE_PK_RIGHT:int = 3;
      
      public static const MODE_PK_AUDIENCE:int = 4;
      
      private var m_leftProfile:AbsPKProfile;
      
      private var m_rightProfile:AbsPKProfile;
      
      private var m_leftRoleData:IroleData;
      
      private var m_rightRoleData:IroleData;
      
      private var m_pkClock:PKClock;
      
      private var m_mode:int;
      
      public function PKView()
      {
         super();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         m_leftProfile = new AbsPKProfile(true);
         m_leftProfile.move(430,4);
         m_rightProfile = new AbsPKProfile(false);
         m_rightProfile.move(574,4);
         m_pkClock = new PKClock(Global.g_ResourcesManager.getResForDisObj("Fla_CompeteTimer_mc") as MovieClip);
         m_pkClock.self.x = 445;
         m_pkClock.self.y = 0;
         addElement(m_leftProfile);
         addElement(m_rightProfile);
         addElement(m_pkClock.self);
         m_leftProfile.setCompeteCount(0);
         m_rightProfile.setCompeteCount(0);
      }
      
      public function updateOtherOrbment(param1:PlayerData) : void
      {
         if(m_leftRoleData && param1.id == m_leftRoleData.id)
         {
            m_leftRoleData = param1;
            m_leftProfile.updateOtherOrbment(m_leftRoleData as PlayerData);
         }
         else if(m_rightRoleData && param1.id == m_rightRoleData.id)
         {
            m_rightRoleData = param1;
            m_rightProfile.updateOtherOrbment(m_rightRoleData as PlayerData);
         }
      }
      
      public function updateRoleGMP(param1:PlayerData) : void
      {
         if(m_leftRoleData && param1.id == m_leftRoleData.id)
         {
            m_leftProfile.updateRoleGMP(m_leftRoleData as PlayerData);
         }
         else if(m_rightRoleData && param1.id == m_rightRoleData.id)
         {
            m_rightProfile.updateRoleGMP(m_rightRoleData as PlayerData);
         }
      }
      
      private function initLeftOrRight(param1:IroleData) : int
      {
         var _loc2_:PlayerData = param1 as PlayerData;
         if(_loc2_ == null || _loc2_.siteType == 1)
         {
            return 4;
         }
         if(_loc2_.social <= 1)
         {
            m_leftRoleData = _loc2_;
            return 2;
         }
         m_rightRoleData = _loc2_;
         return 3;
      }
      
      public function updateShield(param1:int, param2:Array) : void
      {
         if(m_leftRoleData && param1 == m_leftRoleData.id)
         {
            m_leftProfile.updateShield(param2);
         }
         else if(m_rightRoleData && param1 == m_rightRoleData.id)
         {
            m_rightProfile.updateShield(param2);
         }
      }
      
      public function update(param1:IroleData) : void
      {
         var _loc2_:MonsterInfo = null;
         if(m_leftRoleData && param1.id == m_leftRoleData.id)
         {
            m_leftRoleData = param1;
            m_leftProfile.update(m_leftRoleData);
         }
         else if(m_rightRoleData && param1.id == m_rightRoleData.id)
         {
            m_rightRoleData = param1;
            m_rightProfile.update(m_rightRoleData);
         }
         else
         {
            initLeftOrRight(param1);
            switch(m_mode - 1)
            {
               case 0:
                  if(param1.social == GameData.me.social)
                  {
                     if(param1.id == GameData.g_id)
                     {
                        m_leftRoleData = param1;
                        m_leftProfile.update(m_leftRoleData);
                     }
                  }
                  else
                  {
                     _loc2_ = DataMonsterControl.getInstance().getMonInfo(param1.classID);
                     if(_loc2_ && _loc2_.bossType == 1)
                     {
                        m_rightRoleData = param1;
                        m_rightProfile.update(m_rightRoleData);
                     }
                  }
                  break;
               case 1:
               case 2:
               case 3:
                  if(param1 == m_leftRoleData)
                  {
                     m_leftProfile.update(m_leftRoleData);
                  }
                  else if(param1 == m_rightRoleData)
                  {
                     m_rightProfile.update(m_rightRoleData);
                  }
                  break;
               default:
                  m_rightRoleData = param1;
                  m_rightProfile.update(m_rightRoleData);
            }
         }
      }
      
      public function setMode(param1:int) : void
      {
         m_mode = param1;
         switch(m_mode - 1)
         {
            case 0:
               m_leftRoleData = GameData.me;
               m_leftProfile.setCompeteCountVisible(false);
               m_rightProfile.setCompeteCountVisible(false);
               m_leftProfile.setFlagVisible(false);
               m_rightProfile.setFlagVisible(false);
               m_pkClock.visible = false;
               m_leftProfile.setCompeteCount(0);
               m_rightProfile.setCompeteCount(0);
               break;
            case 1:
               m_leftRoleData = GameData.me;
               m_leftProfile.setCompeteCountVisible(true);
               m_rightProfile.setCompeteCountVisible(true);
               m_leftProfile.setFlagVisible(true);
               m_rightProfile.setFlagVisible(true);
               m_pkClock.visible = true;
               break;
            case 2:
               m_rightRoleData = GameData.me;
               m_leftProfile.setCompeteCountVisible(true);
               m_rightProfile.setCompeteCountVisible(true);
               m_leftProfile.setFlagVisible(true);
               m_rightProfile.setFlagVisible(true);
               m_pkClock.visible = true;
               break;
            case 3:
               m_leftProfile.setCompeteCountVisible(true);
               m_rightProfile.setCompeteCountVisible(true);
               m_leftProfile.setFlagVisible(true);
               m_rightProfile.setFlagVisible(true);
               m_pkClock.visible = true;
         }
         var _loc2_:MovieClip = PKKingControl.getInstance().loadingDanMovieRes;
         if(_loc2_)
         {
            _loc2_.scaleX = 0.5;
            _loc2_.scaleY = 0.5;
            _loc2_.x = m_pkClock.self.x + m_pkClock.self.width / 2 - _loc2_.width / 2;
            _loc2_.y = 90;
            addElement(_loc2_);
         }
      }
      
      public function setCompeteCount(param1:int, param2:int) : void
      {
         switch(m_mode - 1)
         {
            case 0:
               m_leftProfile.setCompeteCount(0);
               m_rightProfile.setCompeteCount(0);
               return;
            case 1:
               m_leftProfile.setCompeteCount(param1);
               m_rightProfile.setCompeteCount(param2);
               break;
            case 2:
               m_leftProfile.setCompeteCount(param2);
               m_rightProfile.setCompeteCount(param1);
               break;
            case 3:
               if(GameData.me.social <= 1)
               {
                  m_leftProfile.setCompeteCount(param1);
                  m_rightProfile.setCompeteCount(param2);
                  break;
               }
               m_leftProfile.setCompeteCount(param2);
               m_rightProfile.setCompeteCount(param1);
         }
      }
      
      public function setCountDown(param1:int) : void
      {
         this.m_pkClock.setCountDown(param1);
      }
      
      public function startCountDown(param1:int) : void
      {
         this.m_pkClock.startCountDown(param1);
      }
      
      public function setWarSoulIndex(param1:int, param2:int) : void
      {
         m_leftProfile.setWarSoulIndex(param1);
         m_rightProfile.setWarSoulIndex(param2);
      }
      
      public function stopCountDown() : void
      {
         this.m_pkClock.stopCountDown();
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(!param1)
         {
            this.m_leftProfile.resetOrbmentInfo();
            this.m_rightProfile.resetOrbmentInfo();
            TweenControl.getInstance().removeTween(m_leftProfile);
            TweenControl.getInstance().removeTween(m_rightProfile);
            PKKingControl.getInstance().removeLoadingDanMovieRes();
         }
         else
         {
            TweenControl.getInstance().addTween(m_leftProfile);
            TweenControl.getInstance().addTween(m_rightProfile);
         }
      }
      
      public function setCompeteCount_StaticPos(param1:int, param2:int) : void
      {
         m_leftProfile.setCompeteCount(param1);
         m_rightProfile.setCompeteCount(param2);
      }
   }
}

