package func.kingdom.ui
{
   import Loading.LoadingConf;
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.ColorMatrixFilter;
   import flash.text.TextField;
   import func.barracks.godCamp.GodCampControl;
   import func.kingdom.KingdomModule;
   import func.kingdom.PlayerKingdomControl;
   import func.kingdom.data.AbsBuildingData;
   import func.kingdom.data.CampBuildingData;
   import func.kingdom.data.KingdomDataControl;
   import func.kingdom.data.KingdomOpenLimitCfgData;
   import func.kingdom.data.KingdomOpenLimitCfgDataItem;
   import func.kingdom.data.StorageBuildingData;
   import func.kingdom.data.TowerBuildingData;
   import func.kingdom.data.WallBuildingData;
   import func.kingdom.kingdomAttack.KingdomAttackControl;
   import func.kingdom.kingdomTower.KingdomTowerConfigData;
   import func.kingdom.kingdomTower.KingdomTowerConfigDataItem;
   import func.kingdom.kingdomTower.KingdomTowerControl;
   import func.kingdom.other.OtherKingdomData;
   import func.kingdomNew.ui.KingdomItem;
   import func.nation.UnitedNationsModule;
   import func.unifyTask.UnifyTaskModule;
   import ui.prompt.PromptControl;
   import uiComponent.movieClip.F_hitArea;
   import uiComponent.text.F_label;
   import utils.ColorMatrix;
   import utils.DisplayTool;
   import utils.easing.TweenUtil;
   import wx.core.UIComponent;
   
   public class KingdomBuildingItem extends KingdomItem
   {
      
      private static var m_buttonName:Array;
      
      private static var m_needHitArea:Array;
      
      public static const PARAM_TYPE:int = 1;
      
      public static const PARAM_WALL:int = 2;
      
      protected var m_buildingId:int;
      
      protected var m_index:int;
      
      protected var m_mcCollect:MovieClip;
      
      private var m_mcMain:MovieClip;
      
      protected var m_mcProgress:MovieClip;
      
      protected var m_mcFire:MovieClip;
      
      private var m_buttonFilter:Array;
      
      private var m_hitArea:F_hitArea;
      
      private var m_enabled:Boolean = true;
      
      private var m_ifRecover:Boolean = false;
      
      private var m_rlIndex:int;
      
      private var m_mcName:MovieClip;
      
      private var m_textLevel:F_label;
      
      private var m_levelUpMovieClip:MovieClip;
      
      private var m_preLevel:int;
      
      private var m_preIconLevel:int = 1;
      
      private var m_hasRelease:Boolean;
      
      protected var m_mcNotOpen:MovieClip;
      
      private var m_mcLevelUpTip:MovieClip;
      
      protected var m_isMyBuilding:Boolean;
      
      private var m_subIndex:int = -1;
      
      private var m_type:int;
      
      private var m_headIcon:ResetBitmap;
      
      private var m_wallBitMap:ResetBitmap;
      
      private var m_nowWallName:String;
      
      public function KingdomBuildingItem(param1:UIComponent, param2:int, param3:String)
      {
         m_className = param3;
         super(null,param1,param2);
         m_isMyBuilding = true;
         initFilter();
         m_index = m_uiIndex;
         m_rlIndex = KingdomDataControl.RECOVERLIST[this.m_index];
      }
      
      public static function get BUTTON_NAME() : Array
      {
         if(!m_buttonName)
         {
            m_buttonName = [];
            m_buttonName[4] = "Storage";
            m_buttonName[7] = "Tower";
            m_buttonName[5] = "Camp";
            m_buttonName[1] = "Home";
            m_buttonName[3] = "Food";
            m_buttonName[2] = "Stone";
            m_buttonName[6] = "Wall";
            m_buttonName[101] = "MoonCake";
         }
         return m_buttonName;
      }
      
      public static function get NEED_HIT_AREA() : Array
      {
         if(!m_needHitArea)
         {
            m_needHitArea = [];
            m_needHitArea[4] = true;
            m_needHitArea[7] = true;
            m_needHitArea[5] = true;
            m_needHitArea[1] = true;
            m_needHitArea[3] = true;
            m_needHitArea[2] = true;
            m_needHitArea[6] = true;
         }
         return m_needHitArea;
      }
      
      public function get subIndex() : int
      {
         return m_subIndex;
      }
      
      public function set subIndex(param1:int) : void
      {
         m_subIndex = param1;
      }
      
      public function get mcMain() : MovieClip
      {
         return m_mcMain;
      }
      
      public function set mcMain(param1:MovieClip) : void
      {
         m_mcMain = param1;
      }
      
      public function get textLevel() : F_label
      {
         return m_textLevel;
      }
      
      public function set textLevel(param1:F_label) : void
      {
         m_textLevel = param1;
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         initName();
         switch(m_uiIndex - 101)
         {
            case 0:
               this.x = 362;
               this.y = 241;
               break;
            default:
               if(KingdomDataControl.BUILDING_POS_ARR[m_uiIndex] is Array)
               {
                  this.x = KingdomDataControl.BUILDING_POS_ARR[m_uiIndex][m_subIndex].x;
                  this.y = KingdomDataControl.BUILDING_POS_ARR[m_uiIndex][m_subIndex].y;
                  break;
               }
               this.x = KingdomDataControl.BUILDING_POS_ARR[m_uiIndex].x;
               this.y = KingdomDataControl.BUILDING_POS_ARR[m_uiIndex].y;
         }
      }
      
      override protected function resetNear() : void
      {
         switch(m_uiIndex - 101)
         {
            case 0:
               m_near = 3;
               break;
            default:
               if(KingdomDataControl.NEAR_ARR[2][m_uiIndex] is Array)
               {
                  m_near = KingdomDataControl.NEAR_ARR[2][m_uiIndex][m_subIndex];
                  break;
               }
               m_near = KingdomDataControl.NEAR_ARR[2][m_uiIndex];
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_resourceName = "KingdomBuilding";
      }
      
      private function initFilter() : void
      {
         var _loc1_:ColorMatrix = new ColorMatrix();
         _loc1_.adjustBrightness(80);
         m_buttonFilter = [new ColorMatrixFilter(_loc1_)];
      }
      
      private function initName() : void
      {
         m_content.mouseEnabled = false;
         m_mcCollect = m_content["fla_mcCollect"] as MovieClip;
         if(m_mcCollect)
         {
            m_mcCollect.gotoAndStop(1);
            m_mcCollect.visible = false;
            m_mcCollect.buttonMode = true;
         }
         else
         {
            m_mcCollect = new MovieClip();
         }
         m_mcMain = m_content["fla_mcMain"] as MovieClip;
         m_mcMain.gotoAndStop(1);
         m_mcMain.buttonMode = true;
         if(NEED_HIT_AREA[this.m_index])
         {
            changeWallEffect("");
            m_hitArea = new F_hitArea(m_mcMain);
         }
         m_mcProgress = m_content["fla_mcProgress"] as MovieClip;
         m_mcProgress.gotoAndStop(1);
         m_mcProgress.visible = false;
         m_mcFire = m_content["fla_mcFire"] as MovieClip;
         m_mcFire.mouseEnabled = false;
         m_mcFire.mouseChildren = false;
         m_mcName = m_content["fla_mcName"] as MovieClip;
         if(m_mcName["fla_textLevel"])
         {
            m_textLevel = new F_label(m_mcName["fla_textLevel"] as TextField);
         }
         m_mcName.mouseEnabled = false;
         m_mcName.mouseChildren = false;
         m_mcNotOpen = m_content["fla_mcNotOpen"] as MovieClip;
         if(m_mcNotOpen)
         {
            m_mcNotOpen.mouseEnabled = false;
            m_mcNotOpen.mouseChildren = false;
         }
         m_mcLevelUpTip = m_content["fla_mcLevelUpTip"] as MovieClip;
         m_mcLevelUpTip.mouseEnabled = false;
         m_mcLevelUpTip.mouseChildren = false;
         m_mcLevelUpTip.visible = false;
         m_mcLevelUpTip.stop();
         m_mcMain.addEventListener("mouseOver",onMouseOver);
         m_mcMain.addEventListener("mouseOut",onMouseOut);
         m_content.addEventListener("addedToStage",onAddedToStage);
         m_content.addEventListener("removedFromStage",onRemoveFromStage);
         m_mcMain.addEventListener("click",onClickMain);
         if(m_mcCollect)
         {
            m_mcCollect.addEventListener("click",onClickCollect);
         }
         m_content.alpha = 0;
      }
      
      private function onAddedToStage(param1:Event) : void
      {
         if(m_enabled)
         {
            m_mcMain.addEventListener("mouseOver",onMouseOver);
            m_mcMain.addEventListener("mouseOut",onMouseOut);
         }
         if(this.m_mcFire.visible)
         {
            DisplayTool.playMovieClip(this.m_mcFire);
         }
      }
      
      private function onRemoveFromStage(param1:Event) : void
      {
         m_mcMain.removeEventListener("mouseOver",onMouseOver);
         m_mcMain.removeEventListener("mouseOut",onMouseOut);
         m_mcMain.filters = null;
         if(this.m_mcFire.visible)
         {
            DisplayTool.stopMovieClip(this.m_mcFire);
         }
      }
      
      public function set enabled(param1:Boolean) : void
      {
         if(this.m_enabled != param1)
         {
            m_enabled = param1;
            if(m_enabled)
            {
               m_mcMain.addEventListener("mouseOver",onMouseOver);
               m_mcMain.addEventListener("mouseOut",onMouseOut);
               this.m_content.mouseChildren = true;
               m_mcMain.buttonMode = true;
            }
            else
            {
               m_mcMain.removeEventListener("mouseOver",onMouseOver);
               m_mcMain.removeEventListener("mouseOut",onMouseOut);
               this.m_mcMain.filters = null;
            }
         }
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         m_mcMain.filters = m_buttonFilter;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         m_mcMain.filters = null;
      }
      
      private function onClickMain(param1:MouseEvent) : void
      {
         this.onClickContent();
      }
      
      protected function onClickCollect(param1:MouseEvent) : void
      {
         var _loc2_:WallBuildingData = null;
         if(m_index == 6)
         {
            _loc2_ = KingdomDataControl.getInstance().getBuildingData(6) as WallBuildingData;
            if(KingdomAttackControl.getInstance().checkShowReport())
            {
               KingdomAttackControl.getInstance().openReportPanel();
            }
            else
            {
               KingdomModule.getInstance().consumeStone();
            }
         }
         else if(m_index == 7)
         {
            if(KingdomTowerControl.getInstance().checkShowReport())
            {
               KingdomTowerControl.getInstance().openTowerReportPanel();
            }
            else
            {
               KingdomModule.getInstance().createArrow();
            }
         }
         else
         {
            this.onClickContent();
         }
      }
      
      protected function onClickContent() : void
      {
         var _loc3_:* = null;
         var _loc2_:* = null;
         var _loc4_:KingdomOpenLimitCfgDataItem = null;
         var _loc1_:int = 0;
         if(m_ifRecover)
         {
            if(KingdomDataControl.m_ifAllRecover)
            {
               switch(getBuildingVisibleStatus())
               {
                  case 0:
                     break;
                  case 1:
                     PromptControl.getInstance().autoDestroyTextAtMousePosition("城池未收复");
                     return;
                  case 2:
                     _loc4_ = KingdomOpenLimitCfgData.getInstance().getItem(m_buildingId);
                     _loc1_ = _loc4_.needHomeLevel;
                     PromptControl.getInstance().autoDestroyTextAtMousePosition("主城等级达到" + _loc1_ + "级后开放");
                     return;
                  case 3:
                     PromptControl.getInstance().autoDestroyTextAtMousePosition("请先点击主城，选择加入国家");
                     return;
               }
               if(m_enabled == false)
               {
                  return;
               }
               if(m_index == 10 && Boolean(LoadingConf.g_isMobile))
               {
                  PromptControl.getInstance().autoDestroyTextAtMousePosition("暂不支持星魂小游戏");
                  return;
               }
               switch(m_index - 1)
               {
                  case 0:
                     UnitedNationsModule.getInstance().switchTab(1,1);
                     break;
                  case 7:
                     GodCampControl.getInstance().openCurrentPanel();
                     break;
                  case 8:
                     UnitedNationsModule.getInstance().switchTab(1,2);
                     break;
                  default:
                     KingdomModule.getInstance().openFunctionPanel(m_buildingId);
                     return;
               }
            }
            else
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("功能将在收复全部建筑后开放，快去收复其他建筑吧！");
            }
         }
         else
         {
            UnifyTaskModule.getInstance().requestEnterOnePass(m_rlIndex);
         }
      }
      
      public function setFireVisible(param1:Boolean) : void
      {
         m_hasRelease = !param1;
         if(this.m_mcFire.visible != param1)
         {
            if(!param1)
            {
               DisplayTool.stopMovieClip(this.m_mcFire);
               m_mcFire.visible = false;
            }
            else
            {
               DisplayTool.playMovieClip(this.m_mcFire);
               m_mcFire.visible = true;
            }
         }
      }
      
      override public function readyToUpdate(... rest) : void
      {
         if(rest.length > 0)
         {
            m_type = rest[0];
         }
         else
         {
            m_type = 0;
         }
         super.readyToUpdate(rest);
      }
      
      private function getBuildingVisibleStatus() : int
      {
         var _loc1_:int = 0;
         var _loc2_:KingdomOpenLimitCfgDataItem = null;
         if(m_index == 1)
         {
            return 0;
         }
         if(KingdomDataControl.kingdom_status == 1)
         {
            return 1;
         }
         _loc1_ = KingdomDataControl.getInstance().getBuildingData(1).level;
         _loc2_ = KingdomOpenLimitCfgData.getInstance().getItem(m_buildingId);
         if(m_index != 5)
         {
            if(_loc2_ && _loc1_ < _loc2_.needHomeLevel)
            {
               return 2;
            }
            return 0;
         }
         switch(m_subIndex - 1)
         {
            case 0:
               return 0;
            case 1:
            case 2:
               return 3;
            default:
               return 1;
         }
      }
      
      private function updateBuildingVisible() : void
      {
         switch(getBuildingVisibleStatus())
         {
            case 0:
               visible = true;
               m_mcName.visible = true;
               if(TweenUtil.hasTween(m_content) == false)
               {
                  setter("alpha",1);
               }
               break;
            case 1:
            case 3:
               if(m_uiIndex == 6)
               {
                  visible = true;
               }
               else
               {
                  visible = false;
               }
               break;
            case 2:
               visible = true;
               TweenUtil.removeTween(m_content,false);
               setter("alpha",0.3);
               m_mcName.visible = false;
         }
         if(m_index == 8 || m_index == 9)
         {
            setter("visible",false);
         }
      }
      
      protected function update() : void
      {
         var _loc3_:int = 0;
         var _loc6_:Array = null;
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         m_buildingId = KingdomModule.getInstance().getBuildingId(m_index,m_subIndex);
         if(m_type != 0)
         {
            if(m_type == this.m_buildingId)
            {
               this.updateCollect();
               return;
            }
         }
         if(m_content.alpha == 0)
         {
            TweenUtil.tweenTo(m_content,2,{"alpha":1});
         }
         var _loc4_:OtherKingdomData = PlayerKingdomControl.getInstance().getMyData();
         changeWallEffect(_loc4_.currentWallBg);
         var _loc1_:AbsBuildingData = KingdomDataControl.getInstance().getBuildingData(m_buildingId);
         this.showBaseData(_loc1_);
         _loc6_ = UnifyTaskModule.getInstance().getRecoverList();
         _loc5_ = 0;
         while(_loc5_ < _loc6_.length)
         {
            if(_loc6_[_loc5_] != 1)
            {
               _loc3_++;
            }
            _loc5_++;
         }
         updateBuildingVisible();
         if(_loc3_ <= 0)
         {
            m_hasRelease = true;
            this.m_mcCollect.visible = false;
            setFireVisible(false);
            m_ifRecover = true;
            this.enabled = true;
         }
         else
         {
            _loc2_ = m_rlIndex;
            if(_loc2_ < _loc6_.length)
            {
               if(_loc6_[_loc2_] != 1)
               {
                  m_hasRelease = false;
                  this.m_mcCollect.visible = true;
                  this.m_mcCollect.gotoAndStop(4);
                  setFireVisible(true);
                  m_ifRecover = false;
               }
               else
               {
                  m_hasRelease = true;
                  this.m_mcCollect.visible = false;
                  setFireVisible(false);
                  m_ifRecover = true;
               }
            }
            else
            {
               m_hasRelease = false;
               this.enabled = false;
            }
         }
         this.checkNotOpen();
         this.checkLevelUp();
         this.updateCollect();
      }
      
      protected function checkLevelUp() : void
      {
         if(!m_mcLevelUpTip)
         {
            return;
         }
         if(!this.m_hasRelease)
         {
            m_mcLevelUpTip.visible = false;
            m_mcLevelUpTip.stop();
         }
         else if(KingdomDataControl.getInstance().checkCanLevelUp(this.m_buildingId) == 0)
         {
            m_mcLevelUpTip.visible = true;
            m_mcLevelUpTip.play();
         }
         else
         {
            m_mcLevelUpTip.visible = false;
            m_mcLevelUpTip.stop();
         }
      }
      
      protected function checkNotOpen() : void
      {
         if(!this.m_mcNotOpen)
         {
            return;
         }
         if(m_hasRelease)
         {
            switch(m_index - 5)
            {
               case 0:
               case 1:
               case 2:
                  m_mcNotOpen.visible = true;
                  break;
               default:
                  m_mcNotOpen.visible = false;
            }
         }
         else
         {
            m_mcNotOpen.visible = false;
         }
      }
      
      protected function showBaseData(param1:AbsBuildingData) : void
      {
         var _loc3_:Boolean = false;
         var _loc2_:int = 0;
         if(param1)
         {
            _loc3_ = false;
            if(m_preLevel != 0 && param1.level > m_preLevel)
            {
               _loc3_ = this.playLevelUpMovie();
            }
            m_preLevel = param1.level;
            if(!_loc3_)
            {
               if(m_textLevel)
               {
                  if(param1.level == 0 || KingdomModule.getInstance().getClassType(m_buildingId) == 5)
                  {
                     m_textLevel.text = "--";
                  }
                  else
                  {
                     m_textLevel.text = param1.level.toString();
                  }
                  trace("城池建筑" + m_buildingId + " " + param1.level);
               }
            }
            _loc2_ = param1.iconLevel;
            if(this.m_preIconLevel != param1.iconLevel)
            {
               this.m_preIconLevel = param1.iconLevel;
               if(!_loc3_)
               {
                  if(m_uiIndex != 6)
                  {
                     this.m_mcMain.gotoAndStop(this.m_preIconLevel);
                     this.updateHitArea();
                  }
               }
            }
         }
         else
         {
            if(m_textLevel)
            {
               m_textLevel.text = "1";
            }
            m_preLevel = 1;
            _loc2_ = 1;
            if(this.m_preIconLevel != 1)
            {
               this.m_preIconLevel = 1;
               this.m_mcMain.gotoAndStop(1);
               this.updateHitArea();
            }
         }
      }
      
      public function updateCollect() : void
      {
         var _loc6_:AbsBuildingData = null;
         var _loc8_:AbsBuildingData = null;
         var _loc9_:AbsBuildingData = null;
         var _loc5_:CampBuildingData = null;
         var _loc7_:String = null;
         var _loc1_:int = 0;
         var _loc3_:StorageBuildingData = null;
         var _loc4_:WallBuildingData = null;
         var _loc10_:TowerBuildingData = null;
         var _loc2_:KingdomTowerConfigDataItem = null;
         if(m_hasRelease)
         {
            switch(this.m_index)
            {
               case 3:
                  _loc6_ = KingdomDataControl.getInstance().getBuildingData(this.m_buildingId);
                  if(_loc6_.currentCollect > 0)
                  {
                     this.m_mcCollect.visible = true;
                     this.m_mcCollect.gotoAndStop(1);
                  }
                  else
                  {
                     this.m_mcCollect.visible = false;
                  }
                  break;
               case 2:
                  _loc8_ = KingdomDataControl.getInstance().getBuildingData(this.m_buildingId);
                  if(_loc8_.currentCollect > 0)
                  {
                     this.m_mcCollect.visible = true;
                     this.m_mcCollect.gotoAndStop(2);
                  }
                  else
                  {
                     this.m_mcCollect.visible = false;
                  }
                  break;
               case 101:
                  _loc9_ = KingdomDataControl.getInstance().getBuildingData(this.m_buildingId);
                  if(_loc9_.currentCollect > 0)
                  {
                     this.m_mcCollect.visible = true;
                     this.m_mcCollect.gotoAndStop(5);
                  }
                  else
                  {
                     this.m_mcCollect.visible = false;
                  }
                  break;
               case 5:
                  _loc5_ = KingdomDataControl.getInstance().getBuildingData(m_buildingId) as CampBuildingData;
                  if(_loc5_.trainStatus == 3 && _loc5_.prop)
                  {
                     _loc7_ = DataSoulAvatarControl.getInstance().getSoulAvata(_loc5_.prop.itemId).battleAvatar;
                     if(m_headIcon == null)
                     {
                        if(_loc5_.prop)
                        {
                           m_headIcon = new ResetBitmap(_loc7_);
                           this.m_mcCollect["fla_mcHeadHolder"].addChild(m_headIcon);
                        }
                     }
                     else
                     {
                        m_headIcon.getBitmapDataByStr(_loc7_);
                     }
                     this.m_mcCollect.visible = true;
                     this.m_mcCollect.gotoAndStop(6);
                  }
                  else
                  {
                     this.m_mcCollect.visible = false;
                  }
                  break;
               case 6:
                  _loc1_ = KingdomDataControl.getInstance().getResNumByType(33);
                  _loc3_ = KingdomDataControl.getInstance().getBuildingData(4) as StorageBuildingData;
                  _loc4_ = KingdomDataControl.getInstance().getBuildingData(6) as WallBuildingData;
                  if(_loc1_ >= 10 && _loc4_.duration < 100)
                  {
                     this.m_mcCollect.visible = true;
                     this.m_mcCollect.gotoAndStop(3);
                     this.enabled = true;
                  }
                  else
                  {
                     this.m_mcCollect.visible = false;
                  }
                  break;
               case 7:
                  _loc10_ = KingdomDataControl.getInstance().getBuildingData(7) as TowerBuildingData;
                  _loc2_ = KingdomTowerConfigData.getInstance().getTodayEvent();
                  if(KingdomTowerControl.getInstance().checkShowReport())
                  {
                     this.m_mcCollect.visible = true;
                     this.m_mcCollect.gotoAndStop(6);
                     this.enabled = true;
                  }
                  else if(_loc10_.arrowNum < _loc10_.maxArrow)
                  {
                     this.m_mcCollect.visible = true;
                     this.m_mcCollect.gotoAndStop(3);
                     this.enabled = true;
                  }
                  else
                  {
                     this.m_mcCollect.visible = false;
                  }
            }
         }
      }
      
      public function playLevelUpMovie() : Boolean
      {
         if(m_levelUpMovieClip)
         {
            return false;
         }
         m_levelUpMovieClip = KingdomModule.getInstance().getLevelUpMovie();
         if(m_levelUpMovieClip)
         {
            KingdomModule.getInstance().closeBuildingPanel(this.m_buildingId);
            this.m_content.addChild(m_levelUpMovieClip);
            if(this.m_mcMain["fla_mcLevelUpPos"])
            {
               m_levelUpMovieClip.x = (this.m_mcMain["fla_mcLevelUpPos"] as MovieClip).x;
               m_levelUpMovieClip.y = (this.m_mcMain["fla_mcLevelUpPos"] as MovieClip).y;
            }
            else
            {
               PromptControl.getInstance().debugText("升级动画没有配置位置！！");
               m_levelUpMovieClip.x = int(this.m_mcMain.x + this.m_mcMain.width * 0.55);
               m_levelUpMovieClip.y = int(this.m_mcMain.y + this.m_mcMain.height - 40);
            }
            m_levelUpMovieClip.gotoAndPlay(1);
            m_levelUpMovieClip.addEventListener("STOP",onStop);
            m_levelUpMovieClip.addEventListener("CHANGE",onChangeShow);
            return true;
         }
         return false;
      }
      
      private function onChangeShow(param1:Event) : void
      {
         if(m_uiIndex != 6)
         {
            this.m_mcMain.gotoAndStop(this.m_preIconLevel);
            this.updateHitArea();
         }
         if(m_textLevel)
         {
            m_textLevel.text = m_preLevel.toString();
         }
      }
      
      private function updateHitArea(param1:* = null) : void
      {
         if(this.m_hitArea)
         {
            this.m_hitArea.update();
         }
      }
      
      private function onStop(param1:Event) : void
      {
         if(m_levelUpMovieClip)
         {
            if(this.m_content.getChildIndex(m_levelUpMovieClip) != -1)
            {
               this.m_content.removeChild(m_levelUpMovieClip);
               m_levelUpMovieClip.removeEventListener("STOP",onStop);
               m_levelUpMovieClip.removeEventListener("CHANGE",onChangeShow);
               m_levelUpMovieClip = null;
            }
         }
      }
      
      private function changeWall() : void
      {
         if(m_index == 6)
         {
            this.m_mcMain.fla_mcBadWall.visible = false;
            this.m_mcMain.fla_mcGoodWall.visible = true;
         }
      }
      
      protected function changeWallEffect(param1:String) : void
      {
         if(m_index == 6)
         {
            this.m_mcMain.mouseChildren = false;
            if(param1 == null || param1 == "")
            {
               changeWall();
            }
            else
            {
               this.m_mcMain.fla_mcBadWall.visible = false;
               this.m_mcMain.fla_mcGoodWall.visible = false;
            }
            if(m_nowWallName != param1)
            {
               m_nowWallName = param1;
               if(m_wallBitMap && m_wallBitMap.parent)
               {
                  m_wallBitMap.parent.removeChild(m_wallBitMap);
               }
               m_wallBitMap = new ResetBitmap(param1);
               this.m_mcMain.fla_mcWallHodler.addChild(m_wallBitMap);
               this.m_mcMain.fla_mcWallHodler.alpha = 0;
               TweenUtil.tweenTo(this.m_mcMain.fla_mcWallHodler,1.5,{
                  "alpha":1,
                  "onComplete":updateHitArea
               });
            }
         }
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         update();
      }
   }
}

