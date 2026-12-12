package ui.godcatch
{
   import Loading.LoadingConf;
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import control.data.DataMapControl;
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import control.map.IScrollMap;
   import control.map.scroll.ScrollMapAutoHorizontal;
   import control.map.scroll.ScrollMapAutoVertical;
   import control.map.scroll.ScrollMapNormal;
   import data.map.MapData;
   import data.map.MapLayerData;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import ui.commonComponent.CommonMouseZoom;
   import ui.prompt.PromptControl;
   import uiComponent.ProgressBar.F_progressBar;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   import utils.DateManage;
   
   public class GodCatchMap extends F_window implements ITween
   {
      
      private var m_currentLayerScrolls:Array;
      
      private var m_currentMapData:MapData;
      
      private var m_canvasArr:Array;
      
      private var m_iRefreshTime:int;
      
      private var m_viewRect:Rectangle;
      
      private var m_mcMapHoder:MovieClip;
      
      private var m_mcMark:MovieClip;
      
      private var m_txtSenceName:F_label;
      
      private var m_txtTime:F_label;
      
      private var m_iAllTime:int;
      
      private var m_arrGodNum:Array;
      
      private var m_arrGodSpeed:Array;
      
      private var m_iPerTime:int;
      
      private var m_addTime:int;
      
      private var m_vecGodItems:Vector.<GodItem>;
      
      private var m_vecShowGodItems:Vector.<GodItem>;
      
      private var m_godsHoder:MovieClip;
      
      private var m_arrProgress:Array;
      
      private var m_mcLigthing:MovieClip;
      
      private var m_mouseHolder:CommonMouseZoom;
      
      private var m_isMouseDown:Boolean;
      
      private var m_progressBar:F_progressBar;
      
      private var m_godListView:GodListView;
      
      private var m_isShowOverMovie:Boolean;
      
      private var m_mcGameOver:MovieClip;
      
      private var m_arrGodShowTime:Array;
      
      private var m_avatar:ResetBitmap;
      
      public function GodCatchMap(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         layer = 10;
         hasMask = true;
         moveable = false;
         m_resourceList = ["WeaponGhostMap"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_WeaponGhost_Map") as MovieClip;
         initPanel();
         super.createChildren();
         startGame();
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         startGame();
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
         removeData();
      }
      
      private function initPanel() : void
      {
         m_mcMapHoder = m_mainView["fla_mcMap"];
         m_mcMark = m_mainView["fla_mcBack"]["fla_mcMark"];
         m_mainView["fla_mcBack"].mouseChildren = false;
         m_mainView["fla_mcBack"].mouseEnabled = false;
         m_currentLayerScrolls = [];
         m_canvasArr = [];
         m_viewRect = new Rectangle(0,0,1000,560);
         m_txtSenceName = new F_label(m_mainView["fla_txtSenceName"]);
         m_txtSenceName.text = "";
         m_txtTime = new F_label(m_mainView["fla_txtTime"]);
         m_txtTime.text = "";
         m_vecGodItems = new Vector.<GodItem>();
         m_vecShowGodItems = new Vector.<GodItem>();
         m_godsHoder = m_mainView["fla_mcGod"];
         var _loc1_:MovieClip = Global.g_ResourcesManager.getResForDisObj("SJ_WeaponGhost_SightBead") as MovieClip;
         _loc1_.mouseChildren = false;
         _loc1_.mouseEnabled = false;
         m_mouseHolder = new CommonMouseZoom(m_godsHoder,_loc1_);
         m_mcLigthing = _loc1_["fla_mcLigthning"];
         m_mcLigthing.stop();
         m_mcLigthing.visible = false;
         m_progressBar = new F_progressBar(m_mainView["fla_mcProgress"]);
         m_progressBar.maxValue = 60000;
         m_progressBar.nowValue = 60000;
         m_godListView = new GodListView(m_mainView["fla_mcpatchItems"]);
         m_mcGameOver = m_mainView["fla_mcEndMovie"];
         m_mcGameOver.stop();
         m_mcGameOver.addFrameScript(m_mcGameOver.totalFrames - 1,onEndGame);
         m_godsHoder.addEventListener("mouseDown",onMouseDown);
         m_godsHoder.addEventListener("mouseUp",onMouseUp);
         this.m_avatar = new ResetBitmap();
         m_mainView.addChild(m_avatar);
         m_avatar.x = 20;
         m_avatar.y = 20;
      }
      
      private function onMouseDown(param1:MouseEvent) : void
      {
         m_isMouseDown = true;
      }
      
      private function onMouseUp(param1:MouseEvent) : void
      {
         m_isMouseDown = false;
      }
      
      private function removeData() : void
      {
         TweenControl.getInstance().removeTween(this);
         clearGod();
         if(m_mouseHolder)
         {
            m_mouseHolder.onZoomOut();
         }
         onMouseUp(null);
         GodCatchControl.instance.updateGodCatchPanel();
      }
      
      private function startGame() : void
      {
         showOverMovie(false);
         m_iRefreshTime = 2000;
         m_currentMapData = DataMapControl.getInstance().getMapData(GodCatchControl.instance.iMapId);
         clearLastMapLayers();
         createScrollLayers();
         updateData();
         TweenControl.getInstance().addTween(this);
         if(m_godListView)
         {
            m_godListView.onUpdateIcon();
         }
         var _loc1_:String = DataSoulAvatarControl.getInstance().getBattleAvatar(GodCatchControl.instance.iSeletedSoulId);
         if(m_avatar)
         {
            m_avatar.getBitmapDataByStr(_loc1_);
         }
      }
      
      public function updateData() : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = GodCatchControl.instance.iSeletedSoulId;
         var _loc2_:CatchGodData = GodCatchControl.instance.getCatchGodDataBySoulId(_loc3_);
         if(_loc2_ == null)
         {
            PromptControl.getInstance().debugText("没数据啊");
            return;
         }
         m_txtSenceName.text = _loc2_.SenceName;
         m_iAllTime = _loc2_.Time * 1000;
         m_arrGodNum = [];
         m_arrGodSpeed = _loc2_.GodSpeed;
         var _loc1_:Array = GodCatchControl.instance.m_curTotalMax;
         for each(var _loc5_:int in _loc1_)
         {
            m_arrGodNum.push(_loc5_);
            _loc4_ += _loc5_;
         }
         m_iPerTime = m_iAllTime / _loc4_;
         m_addTime = 0;
         m_arrProgress = _loc2_.Progress;
         m_arrGodShowTime = _loc2_.GodShowTime;
         m_progressBar.nowValue = 60000;
      }
      
      private function clearLastMapLayers() : void
      {
         var _loc2_:IScrollMap = null;
         var _loc1_:int = 0;
         while(_loc1_ < m_currentLayerScrolls.length)
         {
            _loc2_ = m_currentLayerScrolls[_loc1_];
            _loc2_.destroy();
            m_canvasArr[_loc1_].graphics.clear();
            m_mcMapHoder.removeChild(m_canvasArr[_loc1_]);
            _loc1_++;
         }
         m_currentLayerScrolls.length = 0;
      }
      
      private function createScrollLayers() : void
      {
         var _loc2_:MapLayerData = null;
         var _loc3_:IScrollMap = null;
         var _loc1_:int = m_currentMapData.layers.length - 1;
         while(_loc1_ >= 0)
         {
            _loc2_ = m_currentMapData.layers[_loc1_];
            _loc3_ = getMapScroll(_loc2_);
            _loc3_.bitmapData = LoadingConf.g_resManager.getResForBitmap(_loc2_.img,2,_loc3_,null,_loc2_.filterColor);
            m_currentLayerScrolls.push(_loc3_);
            if(m_canvasArr[_loc1_] == null)
            {
               m_canvasArr[_loc1_] = new Shape();
            }
            m_mcMapHoder.addChild(m_canvasArr[_loc1_]);
            _loc1_--;
         }
      }
      
      private function getMapScroll(param1:MapLayerData) : IScrollMap
      {
         if(param1.autoScrollSpeed == 0)
         {
            return new ScrollMapNormal(param1);
         }
         switch(param1.direction)
         {
            case 0:
               return new ScrollMapNormal(param1);
            case 1:
               return new ScrollMapAutoHorizontal(param1,-1);
            case 2:
               return new ScrollMapAutoHorizontal(param1,1);
            case 3:
               return new ScrollMapAutoVertical(param1,-1);
            case 4:
               return new ScrollMapAutoVertical(param1,1);
            default:
               throw Error("没有该地图滚动类型:" + param1.direction);
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc5_:IScrollMap = null;
         var _loc6_:* = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         if(m_mcMark == null)
         {
            return;
         }
         if(m_godListView)
         {
            m_godListView.refresh(param1);
         }
         if(m_iAllTime <= 0)
         {
            if(!m_isShowOverMovie)
            {
               showOverMovie(true);
            }
         }
         updateGod(param1);
         updateMarkPosition();
         m_iRefreshTime += param1;
         if(m_iRefreshTime < 300)
         {
            return;
         }
         while(_loc2_ < m_currentLayerScrolls.length)
         {
            _loc5_ = m_currentLayerScrolls[_loc2_];
            _loc5_.scroll(m_canvasArr[_loc2_].graphics,m_viewRect.x,m_viewRect.y,m_viewRect.width,m_viewRect.height,m_iRefreshTime,true);
            _loc2_++;
         }
         m_iRefreshTime = 0;
         updateGodList();
      }
      
      private function updateGodList() : void
      {
         var _loc1_:CatchGodData = null;
         if(m_godListView)
         {
            _loc1_ = GodCatchControl.instance.getCatchGodDataBySoulId(GodCatchControl.instance.iSeletedSoulId);
            if(_loc1_)
            {
               m_godListView.updatePatchNum(_loc1_.GodList);
            }
         }
      }
      
      private function updateMarkPosition() : void
      {
         if(stage == null)
         {
            return;
         }
         var _loc1_:Number = Number(stage.mouseX);
         var _loc2_:Number = Number(stage.mouseY);
         m_mcMark.x = _loc1_ - m_mcMark.width / 2;
         m_mcMark.y = _loc2_ - m_mcMark.height / 2;
      }
      
      private function updateGod(param1:int) : void
      {
         m_iAllTime -= param1;
         if(m_iAllTime < 0)
         {
            m_iAllTime = 0;
         }
         var _loc2_:int = m_iAllTime / 1000;
         m_txtTime.text = DateManage.getInstance().getChangeTimeFormat(_loc2_);
         if(m_iAllTime <= 0)
         {
            PromptControl.getInstance().debugText("到时间");
            return;
         }
         AddGod(param1);
         updateGodPosition(param1);
      }
      
      private function AddGod(param1:int) : void
      {
         var _loc6_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         m_addTime += param1;
         if(m_addTime < m_iPerTime)
         {
            return;
         }
         m_addTime = 0;
         for each(var _loc7_:int in m_arrGodNum)
         {
            _loc6_ += _loc7_;
         }
         var _loc2_:int = Math.random() * _loc6_;
         var _loc5_:int = int(m_arrGodNum.length);
         _loc6_ = 0;
         _loc4_ = 0;
         while(_loc4_ < _loc5_)
         {
            _loc6_ += m_arrGodNum[_loc4_];
            if(_loc6_ > _loc2_)
            {
               m_arrGodNum[_loc4_] -= 1;
               break;
            }
            _loc3_++;
            _loc4_++;
         }
         getOneGod(_loc3_ + 1,m_arrGodSpeed[_loc3_],m_arrProgress[_loc3_],m_arrGodShowTime[_loc3_]);
      }
      
      private function getOneGod(param1:int, param2:int, param3:Array, param4:int) : void
      {
         var _loc5_:GodItem = null;
         if(m_vecGodItems.length > 0)
         {
            _loc5_ = m_vecGodItems.pop();
         }
         else
         {
            _loc5_ = new GodItem();
         }
         _loc5_.updateItem(param1,param2,param3,param4);
         m_godsHoder.addChild(_loc5_);
         m_vecShowGodItems.push(_loc5_);
      }
      
      private function clearGod() : void
      {
         var _loc3_:GodItem = null;
         var _loc1_:int = 0;
         var _loc2_:int = int(m_vecShowGodItems.length);
         _loc1_ = 0;
         while(_loc1_ < _loc2_)
         {
            _loc3_ = m_vecShowGodItems[_loc1_];
            if(_loc3_.parent)
            {
               _loc3_.parent.removeChild(_loc3_);
            }
            _loc3_.removeItem();
            m_vecGodItems.push(_loc3_);
            _loc1_++;
         }
         m_vecShowGodItems.length = 0;
      }
      
      private function updateGodPosition(param1:int) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:GodItem = null;
         var _loc3_:int = 0;
         var _loc2_:int = int(m_progressBar.nowValue);
         for each(_loc6_ in m_vecShowGodItems)
         {
            _loc6_.updatePosition(param1,m_isMouseDown);
            if(_loc6_.isShowLigthning())
            {
               if(_loc2_ == 0)
               {
                  _loc6_.dispatchEvent(new MouseEvent("mouseUp"));
               }
               _loc5_ = true;
            }
         }
         if(!_loc5_)
         {
            if(m_isMouseDown)
            {
               _loc5_ = true;
            }
         }
         _loc2_ = m_progressBar.nowValue + param1 * 10;
         if(_loc2_ >= m_progressBar.maxValue)
         {
            _loc2_ = int(m_progressBar.maxValue);
         }
         m_progressBar.nowValue = _loc2_;
         m_mcLigthing.visible = _loc5_;
         if(_loc5_)
         {
            _loc2_ = m_progressBar.nowValue - param1 * 30;
            if(_loc2_ <= 0)
            {
               _loc2_ = 0;
            }
            m_progressBar.nowValue = _loc2_;
            m_mcLigthing.play();
         }
         else
         {
            m_mcLigthing.stop();
         }
         var _loc4_:int = int(m_vecShowGodItems.length);
         _loc3_ = 0;
         while(_loc3_ < _loc4_)
         {
            if(m_vecShowGodItems[_loc3_].isTimeOver())
            {
               _loc6_ = m_vecShowGodItems[_loc3_];
               if(_loc6_.parent)
               {
                  _loc6_.parent.removeChild(_loc6_);
               }
               _loc6_.removeItem();
               m_vecGodItems.push(_loc6_);
               m_vecShowGodItems[_loc3_] = m_vecShowGodItems[_loc4_ - 1];
               m_vecShowGodItems.length = _loc4_ - 1;
               _loc4_ -= 1;
               _loc3_--;
            }
            _loc3_++;
         }
      }
      
      private function showOverMovie(param1:Boolean) : void
      {
         m_isShowOverMovie = param1;
         m_mcGameOver.visible = param1;
         if(param1)
         {
            m_mcGameOver.gotoAndPlay(1);
         }
         else
         {
            m_mcGameOver.stop();
         }
      }
      
      private function onEndGame() : void
      {
         m_mcGameOver.stop();
         GodCatchControl.instance.onOpenEvaluete();
         removeData();
      }
   }
}

