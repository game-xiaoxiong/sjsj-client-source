package control.ui
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.AchieveControl;
   import control.map.MapControl;
   import control.map.MapRenderControl;
   import control.pass.PassControl;
   import control.player.MoveAllPlayerControl;
   import control.player.RolePlayerControl;
   import control.practiceTower.PracticeTowerControl;
   import control.room.RoomControl;
   import data.GameData;
   import func.chaosDemo.ChaosDemoControl;
   import func.desperatePass.DesperatePassControl;
   import func.newOrbment.NewOrbmentControl;
   import func.orbment.OrbmentModule;
   import module.ModuleManager;
   import module.StaticModule;
   import newFunc.fairRace.FairRaceControl;
   import newFunc.qiHunPass.QiHunPassControl;
   import newFunc.teamHall.TeamHallControl;
   import newFunc.thousandTower.ThousandTowerControl;
   import ui.PopUpControl;
   import ui.customerService.CustomerServiceControl;
   import ui.mainUI.MainUIContorl;
   import ui.newSoulSkill.SoulSkillControl;
   import ui.profile.RoleInfoManager;
   import ui.shortcut.ShortcutControl;
   import ui.soul.SoulControl;
   import wx.core.UIComponent;
   
   public class UIEnableControl
   {
      
      private static var m_fightView:UIComponent = new UIComponent();
      
      public function UIEnableControl()
      {
         super();
      }
      
      public static function resetFaceView() : void
      {
         m_fightView.isExclusive = true;
         m_fightView.exclusiveType = 1;
         if(staticCFG.isHideScene())
         {
            ShortcutControl.getInstance().hideShortCut();
            ShortcutControl.getInstance().hideMoveToStop();
            ShortcutControl.getInstance().hideAudience();
            RoleInfoManager.setProfileVisible(false);
            ChatControl.getInstance().resetVisible();
            RoomControl.getInstance().hideAll = false;
            PopUpControl.removePopUp(m_fightView);
            PopUpControl.showNeedPassPanel();
            MoveAllPlayerControl.getInstance().updateMaxDis(0);
            RoleInfoManager.showEmojiPanel();
            if(RoomControl.getInstance().checkInRoomType(53))
            {
               FairRaceControl.getInstance().openPanel();
               FairRaceControl.getInstance().clearTempSoulOrbmentSkill();
            }
            PassControl.getInstance().showCommonAreaView(!GameData.g_isClassicMode);
            if(RoomControl.getInstance().checkInRoomType(181852))
            {
               DesperatePassControl.getInstance().openPanel();
            }
            if(RoomControl.getInstance().checkInRoomType(182342))
            {
               ChaosDemoControl.getInstance().openPanel();
            }
            if(QiHunPassControl.getInstance().isQiHunPassId(RoomControl.getInstance().stateData.roomType))
            {
               QiHunPassControl.getInstance().openPanel();
            }
         }
         else
         {
            PopUpControl.closeAllPopUpPanel();
            CustomerServiceControl.getInstance().closePanel();
            if(!staticCFG.isCommonArea())
            {
               ShortcutControl.getInstance().showShortCut();
               ShortcutControl.getInstance().showMoveToStop();
               ShortcutControl.getInstance().showAudience();
               RoleInfoManager.setProfileVisible(true);
            }
            else
            {
               ShortcutControl.getInstance().hideShortCut();
               ShortcutControl.getInstance().hideMoveToStop();
               ShortcutControl.getInstance().hideAudience();
               RoleInfoManager.setProfileVisible(false);
            }
            AchieveControl.getInstance().closePanel();
            SoulControl.getInstance().closePanel();
            ModuleManager.getInstance().closePanel(StaticModule.name_SoulPalace);
            ModuleManager.getInstance().closePanel(StaticModule.name_HunterSoul);
            ModuleManager.getInstance().closePanel(StaticModule.name_SoulCatch);
            PracticeTowerControl.getInstance().closePanel();
            ChatControl.getInstance().resetVisible();
            RoomControl.getInstance().hideAll = true;
            PopUpControl.addPopUp(m_fightView);
            var _loc1_:* = staticCFG.currentFightArea;
            OrbmentModule.getInstance().closeOrbmentPanel();
            OrbmentModule.getInstance().hideSkillPanel();
            NewOrbmentControl.getInstance().closeOrbmentPanel();
            SoulSkillControl.getInstance().closePanel();
            RoleInfoManager.showEmojiPanel();
         }
         MapControl.getInstance().handlerRedPacketEffect();
         TeamHallControl.getInstance().showTeamHall(staticCFG.isHideScene());
         ThousandTowerControl.getInstance().showThousandTowerPanel(staticCFG.isHideScene());
      }
      
      public static function showChat() : void
      {
         ChatControl.getInstance().setChatPanelVisible(true);
      }
      
      public static function initDisabled(param1:Boolean) : void
      {
      }
      
      public static function initDisabled2(param1:Boolean) : void
      {
      }
      
      public static function onlyShowSprite() : void
      {
         Global.g_SceneManager.m_layer_floor.visible = false;
         Global.g_SceneManager.m_layer_background.visible = false;
         Global.g_SceneManager.m_layer_ui.visible = false;
         Global.g_SceneManager.m_layer_face.visible = false;
         Global.g_SceneManager.m_layer_mainview.visible = false;
         Global.g_SceneManager.m_layer_module.visible = false;
         Global.g_SceneManager.m_layer_particle.visible = false;
         Global.g_SceneManager.m_layer_sprite.visible = true;
      }
      
      public static function onlyShowSpriteAndBackGround() : void
      {
         Global.g_SceneManager.layerFloor.visible = false;
         Global.g_SceneManager.layerUI.visible = false;
         Global.g_SceneManager.m_layer_face.visible = false;
         Global.g_SceneManager.layerMainView.visible = false;
         Global.g_SceneManager.m_layer_module.visible = false;
         Global.g_SceneManager.m_layer_particle.visible = false;
         Global.g_SceneManager.m_layer_sprite.visible = true;
         Global.g_SceneManager.m_layer_background.visible = true;
      }
      
      public static function showAllLayer() : void
      {
         Global.g_SceneManager.m_layer_floor.visible = true;
         Global.g_SceneManager.m_layer_ui.visible = true;
         Global.g_SceneManager.m_layer_face.visible = true;
         Global.g_SceneManager.layerMainView.visible = true;
         Global.g_SceneManager.m_layer_module.visible = true;
         Global.g_SceneManager.m_layer_particle.visible = true;
         Global.g_SceneManager.m_layer_sprite.visible = true;
         Global.g_SceneManager.m_layer_background.visible = true;
         resetAllByMap();
      }
      
      public static function resetAllByMap() : void
      {
         if(GameData.me)
         {
            GameData.me.desPos = null;
            GameData.me.findPath = null;
         }
         resetFaceView();
         resetShowScene();
         resetCommonArea();
      }
      
      public static function resetShowScene() : void
      {
         if(GameData.g_isClassicMode && Boolean(staticCFG.isHideScene()))
         {
            Global.g_SceneManager.hideScene();
            MapRenderControl.getInstance().stop = true;
            RolePlayerControl.getInstance().hideScene = true;
         }
         else
         {
            Global.g_SceneManager.showScene();
            MapRenderControl.getInstance().stop = false;
            RolePlayerControl.getInstance().hideScene = false;
         }
         if(MainUIContorl.getInstance().mainUIView)
         {
            MainUIContorl.getInstance().mainUIView.showOrHidenScene(GameData.g_isClassicMode);
            MainUIContorl.getInstance().mainUIView.updateCharacterPanel(!GameData.g_isClassicMode);
         }
      }
      
      public static function resetCommonArea() : void
      {
         if(GameData.g_isClassicMode)
         {
            if(staticCFG.isCommonArea())
            {
               if(MainUIContorl.getInstance().mainUIView)
               {
                  PopUpControl.toShowMainUI();
                  MainUIContorl.getInstance().mainUIView.showOrHidenScene(false);
                  MainUIContorl.getInstance().mainUIView.updateCharacterPanel(true);
               }
            }
            else if(MainUIContorl.getInstance().mainUIView)
            {
               if(staticCFG.isHideScene())
               {
                  MainUIContorl.getInstance().mainUIView.showOrHidenScene(true);
               }
               else
               {
                  PopUpControl.toHide(MainUIContorl.getInstance().mainUIView);
               }
               MainUIContorl.getInstance().mainUIView.updateCharacterPanel(false);
            }
         }
         else if(staticCFG.isCommonArea())
         {
            if(MainUIContorl.getInstance().mainUIView)
            {
               PopUpControl.toShowMainUI();
            }
         }
      }
   }
}

