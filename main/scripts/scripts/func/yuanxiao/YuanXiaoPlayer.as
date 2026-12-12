package func.yuanxiao
{
   import cfg.Global;
   import control.KeyControl;
   import control.RenderControl;
   import control.data.DataActionControl;
   import data.GameData;
   import data.PlayerData;
   import flash.display.MovieClip;
   import render.role.Player4Story;
   
   public class YuanXiaoPlayer
   {
      
      private var m_mcView:MovieClip;
      
      private var m_bIsA:Boolean;
      
      private var m_bIsD:Boolean;
      
      private var m_mcBombLittle:MovieClip;
      
      private var m_mcBombLarge:MovieClip;
      
      private var m_isBombon:Boolean;
      
      private var m_actPlayer:Player4Story;
      
      private var m_actPlayerData:PlayerData;
      
      private var m_nTime:Number = 0;
      
      public function YuanXiaoPlayer(param1:MovieClip)
      {
         super();
         m_mcView = param1;
         initPlayer();
      }
      
      private function initPlayer() : void
      {
         onRemoveMovie(m_mcView["fla_mcBombNVLittle"]);
         onRemoveMovie(m_mcView["fla_mcBombNVLarge"]);
         onRemoveMovie(m_mcView["fla_mcBombNAMLittle"]);
         onRemoveMovie(m_mcView["fla_mcBombNANLarge"]);
         if(GameData.me.sex == 0)
         {
            m_mcView["fla_mcPlayerNam"].visible = false;
            m_mcBombLittle = m_mcView["fla_mcBombNVLittle"];
            m_mcBombLarge = m_mcView["fla_mcBombNVLarge"];
         }
         else
         {
            m_mcView["fla_mcPlayerNV"].visible = false;
            m_mcBombLittle = m_mcView["fla_mcBombNAMLittle"];
            m_mcBombLarge = m_mcView["fla_mcBombNANLarge"];
         }
         m_mcBombLittle.stop();
         m_mcBombLarge.stop();
         m_mcView.addChild(m_mcBombLarge);
         m_mcView.addChild(m_mcBombLittle);
         m_mcBombLittle.visible = false;
         m_mcBombLarge.visible = false;
         m_mcBombLittle.addFrameScript(m_mcBombLittle.totalFrames - 1,onBombEnd);
         m_mcBombLarge.addFrameScript(m_mcBombLarge.totalFrames - 1,onBombEnd);
         updatePengZi();
         initActPlayer();
      }
      
      private function onRemoveMovie(param1:MovieClip) : void
      {
         if(param1 && param1.parent)
         {
            param1.parent.removeChild(param1);
            param1.stop();
         }
      }
      
      public function onPlayeCanMove(param1:Boolean) : void
      {
         if(param1)
         {
            KeyControl.addKeyDownListener(onKeyDown);
            KeyControl.addKeyUpListener(onKeyUp);
         }
         else
         {
            KeyControl.removeKeyDownListener(onKeyDown);
            KeyControl.removeKeyUpListener(onKeyUp);
         }
      }
      
      public function onKeyDown(param1:int) : void
      {
         switch(param1)
         {
            case 65:
            case 37:
               m_bIsA = true;
               break;
            case 68:
            case 39:
               m_bIsD = true;
         }
      }
      
      public function onKeyUp(param1:int) : void
      {
         switch(param1)
         {
            case 65:
            case 37:
               m_bIsA = false;
               break;
            case 68:
            case 39:
               m_bIsD = false;
         }
      }
      
      public function onUpdatePlayer(param1:int) : void
      {
         if(m_mcView == null)
         {
            return;
         }
         if(m_actPlayer != null)
         {
            m_actPlayer.refresh(param1);
         }
         if(m_isBombon)
         {
            return;
         }
         updatePlayerPosition(param1);
         updatePlayerDir();
         updatePengZi();
      }
      
      private function updatePlayerPosition(param1:int) : void
      {
         m_nTime += param1;
         var _loc2_:int = 1;
         var _loc3_:Number = m_mcView.x;
         if(m_bIsA && !m_bIsD)
         {
            _loc3_ -= YuanXiaoData.getInstance().iPlayerSpeed * m_nTime / 1000;
            if(_loc3_ <= 0)
            {
               _loc3_ = 0;
            }
         }
         if(m_bIsD && !m_bIsA)
         {
            _loc3_ += YuanXiaoData.getInstance().iPlayerSpeed * m_nTime / 1000;
            if(_loc3_ >= 900)
            {
               _loc3_ = 900;
            }
         }
         m_mcView.x = _loc3_;
         m_nTime = 0;
      }
      
      private function updatePlayerDir() : void
      {
         if(m_bIsA && !m_bIsD)
         {
            if(m_mcView.scaleX != 1)
            {
               m_mcView.scaleX = 1;
               m_mcView.x -= 230;
            }
         }
         if(m_bIsD && !m_bIsA)
         {
            if(m_mcView.scaleX != -1)
            {
               m_mcView.scaleX = -1;
               m_mcView.x += 230;
            }
         }
      }
      
      private function onBombEnd() : void
      {
         m_mcBombLittle.stop();
         m_mcBombLarge.stop();
         m_isBombon = false;
         m_mcBombLittle.visible = false;
         m_mcBombLarge.visible = false;
      }
      
      public function playerIsBomb() : void
      {
         if(m_mcView == null)
         {
            return;
         }
         m_isBombon = true;
         if(YuanXiaoData.getInstance().iLarge)
         {
            m_mcBombLarge.visible = true;
            m_mcBombLarge.gotoAndPlay(1);
         }
         else
         {
            m_mcBombLittle.visible = true;
            m_mcBombLittle.gotoAndPlay(1);
         }
      }
      
      private function updatePengZi() : void
      {
         m_mcView["fla_mcLarge"].visible = false;
         m_mcView["fla_mcLittle"].visible = false;
      }
      
      public function getHitArea() : MovieClip
      {
         if(YuanXiaoData.getInstance().iLarge)
         {
            return m_mcBombLarge;
         }
         return m_mcBombLittle;
      }
      
      private function initActPlayer() : void
      {
         m_mcView["fla_mcPlayerNam"].visible = false;
         m_mcView["fla_mcPlayerNV"].visible = false;
         if(m_actPlayer != null)
         {
            return;
         }
         m_actPlayerData = new PlayerData();
         m_actPlayerData.soulID = 10098;
         m_actPlayerData.classID = 10098;
         m_actPlayerData.suitSoulId = 1;
         m_actPlayerData.actID = 2;
         m_actPlayerData.panelDir = -1;
         m_actPlayerData.h = 0;
         m_actPlayerData.name = "";
         m_actPlayerData.HP = 99999;
         m_actPlayerData.maxHP = 99999;
         m_actPlayerData.x = 160;
         m_actPlayerData.y = 190;
         m_actPlayer = new Player4Story(Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance());
         m_actPlayer.reset(m_actPlayerData);
         m_actPlayer.stopRenderShadowAndName(true);
         m_mcView.addChildAt(m_actPlayer,0);
      }
   }
}

