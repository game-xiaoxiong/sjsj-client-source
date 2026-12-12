package control.map
{
   import animation.ITween;
   import cfg.Global;
   import cfg.staticCFG;
   import control.TweenControl;
   import control.data.DataMapControl;
   import control.obstacleMonster.ObstacleMonsterController;
   import control.pass.PassControl;
   import control.player.RolePlayerControl;
   import control.skill.HitTestCampManage;
   import control.skill.SkillActControl;
   import cookie.CacheData;
   import data.GameData;
   import data.map.MapData;
   import event.GameEvent;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import newFunc.bonFire.BonFireControl;
   import newFunc.musicSetting.MusicSettingControl;
   import render.role.Player;
   import soundPlayer.BackGroundSound;
   import ui.backpack.BackpackControl;
   import ui.mainUI.MainUIContorl;
   import utils.ColorTool;
   
   public final class MapControl implements ITween
   {
      
      private static var g_instance:MapControl;
      
      private static var MAP_SKIN_MARK:Array = [[50040,1004101,1004001],[50041,1004101,1004001]];
      
      public var m_currentMapData:MapData;
      
      public var m_showSwitch:Boolean = true;
      
      public var redPacketStatus:int = 0;
      
      private var m_mask:MovieClip;
      
      private var m_player:Player;
      
      public function MapControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : MapControl
      {
         if(g_instance == null)
         {
            g_instance = new MapControl();
         }
         return g_instance;
      }
      
      public static function isSceneOpen(param1:int) : Boolean
      {
         var _loc2_:MapData = DataMapControl.getInstance().getMapData(param1);
         if(!_loc2_ || _loc2_.type != 1)
         {
            return true;
         }
         return false;
      }
      
      public function switchMap(param1:int) : void
      {
         if(m_currentMapData)
         {
            BackGroundSound.getInstance().stopMusic(m_currentMapData.soundName);
         }
         m_currentMapData = DataMapControl.getInstance().getMapData(param1);
         staticCFG.regionType = m_currentMapData.regionType;
         MapRenderControl.getInstance().switchMap(m_currentMapData);
         MapGridControl.getInstance().switchMap(m_currentMapData);
         MapDecorationControl.getInstance().switchMap(m_currentMapData);
         MapTransportControl.getInstance().switchMap(m_currentMapData,MapGridControl.getInstance().transportData);
         MapParticleControl.getInstance().switchMap(m_currentMapData);
         playMusic();
         closePanelSwitchMap();
         SkillActControl.getInstance().removeSelectCircle();
         Global.g_NetEvents.dispatchEvent(new GameEvent("GAME_SCENETYPE_SUCCESS_CHANGE"));
      }
      
      public function playMusic() : void
      {
         var _loc2_:Array = null;
         var _loc1_:int = 0;
         if(m_currentMapData.id == 10101)
         {
            if(CacheData.getInstance().MusicSelectState)
            {
               GameData.g_musicSelect = 1;
            }
            else
            {
               GameData.g_musicSelect = 0;
            }
            if(BonFireControl.getInstance().checkPlayBonFireMusic())
            {
               BackGroundSound.getInstance().playMusic("gaohuo");
            }
            else
            {
               _loc2_ = GameData.g_musicList;
               _loc1_ = MusicSettingControl.getInstance().currentBgmIndex;
               BackGroundSound.getInstance().playMusic(GameData.g_musicList[_loc1_]);
            }
         }
         else
         {
            BackGroundSound.getInstance().playMusic(m_currentMapData.soundName);
         }
      }
      
      public function closePanelSwitchMap() : void
      {
         BackpackControl.getInstance().closePanelBackpack();
      }
      
      public function resetSwitchEnable(param1:Boolean = true) : void
      {
         if(!m_currentMapData)
         {
            return;
         }
         if(m_currentMapData.isTDInstance && !PassControl.getInstance().showBossArrow)
         {
            MapTransportControl.getInstance().enableSwitch = false;
            MapGridControl.getInstance().enableSwitch = false;
            return;
         }
         if(m_currentMapData.isParkourInstance)
         {
            MapTransportControl.getInstance().enableSwitch = false;
            MapGridControl.getInstance().enableSwitch = false;
            ObstacleMonsterController.getInstance().start();
            return;
         }
         if(!HitTestCampManage.isShowTransport() || !m_showSwitch)
         {
            if(param1)
            {
               MapTransportControl.getInstance().enableSwitch = false;
               MapGridControl.getInstance().enableSwitch = false;
            }
         }
         else if(HitTestCampManage.isShowTransport() && staticCFG.currentFightArea != 7 && staticCFG.currentFightArea != 10 && staticCFG.currentFightArea != 9)
         {
            MapTransportControl.getInstance().enableSwitch = true;
            MapGridControl.getInstance().enableSwitch = true;
         }
         else if(param1 == true)
         {
            MapTransportControl.getInstance().enableSwitch = false;
            MapGridControl.getInstance().enableSwitch = false;
         }
      }
      
      public function get mapData() : MapData
      {
         return m_currentMapData;
      }
      
      public function showSkinFootMark(param1:int) : Boolean
      {
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         if(param1 > 0)
         {
            _loc3_ = 0;
            while(_loc3_ < MAP_SKIN_MARK.length)
            {
               _loc2_ = MAP_SKIN_MARK[_loc3_];
               _loc4_ = int(_loc2_.length);
               if(_loc2_[0] == GameData.me.mapID)
               {
                  _loc5_ = 1;
                  while(_loc5_ < _loc4_)
                  {
                     if(_loc2_[_loc5_] == param1)
                     {
                        return true;
                     }
                     _loc5_++;
                  }
               }
               _loc3_++;
            }
         }
         return false;
      }
      
      public function handlerRedPacketEffect() : void
      {
      }
      
      public function playGiveGiftEffect() : void
      {
         if(MainUIContorl.getInstance().mainUIView)
         {
            MainUIContorl.getInstance().mainUIView.addGiveGiftEffect();
         }
      }
      
      public function showMapColor(param1:Boolean) : void
      {
         if(!param1)
         {
            Global.g_SceneManager.addBackGroundFilter(null);
         }
         else
         {
            Global.g_SceneManager.addBackGroundFilter(ColorTool.FILTER_GREY_COLOR);
         }
      }
      
      public function showPassMask(param1:Boolean) : void
      {
         if(!param1)
         {
            if(m_mask)
            {
               Global.g_SceneManager.layerMainView.removeChild(m_mask);
               m_mask = null;
            }
            TweenControl.getInstance().removeTween(this);
         }
         else
         {
            if(!m_mask)
            {
               m_mask = Global.g_ResourcesManager.getResForDisObj("SJ_Pass_Mask_MC") as MovieClip;
            }
            Global.g_SceneManager.layerMainView.addChildAt(m_mask,0);
            TweenControl.getInstance().addTween(this);
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:Point = null;
         if(!m_player)
         {
            if(GameData.me)
            {
               m_player = RolePlayerControl.getInstance().getPlayer(GameData.me.id) as Player;
            }
         }
         if(m_player)
         {
            _loc2_ = m_player.localToGlobal(new Point(0,0));
            m_mask.x = _loc2_.x - 1000;
            m_mask.y = _loc2_.y - 560 - 70 + m_player.h;
         }
      }
   }
}

