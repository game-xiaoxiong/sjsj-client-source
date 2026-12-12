package func.gradualOpen
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.load.ResetBitmap;
   import data.GameData;
   import event.GameEvent;
   import event.LocalEvent;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import func.delayMsg.DelayMsgControl;
   import func.mission.MissionModule;
   import module.AbsModule;
   import net.protocol.newTask.Send;
   import ui.PopUpControl;
   import ui.newGuide.NewGuideControl;
   import ui.topButton.BottomButtonControl;
   import ui.topButton.MainButtonControl;
   import ui.topButton.TopButtonControl;
   import utils.DisplayTool;
   import utils.easing.TweenUtil;
   import wx.core.UIComponent;
   
   public class GradualOpenModule extends AbsModule
   {
      
      public static var Should_Open:Boolean;
      
      public static const BOTTOM_BUTTON:int = 1;
      
      public static const MAIN_BUTTON:int = 2;
      
      public static const TOP_BUTTON:int = 3;
      
      public static var originTime:int = 1374764400;
      
      private static var m_instance:GradualOpenModule;
      
      private var m_infoArr:Array;
      
      private var m_targetId:int = -1;
      
      private var m_mask:Sprite;
      
      private var m_preOpenPanel:GradualPreOpen;
      
      private var m_preVisible:Boolean = true;
      
      private var m_showPanel:GradualOpenPanel;
      
      private var m_showPanelTobeOpen:Boolean;
      
      private var m_info:OneOpenItem;
      
      private var m_movieStep1:MovieClip;
      
      private var m_movieStep2:MovieClip;
      
      private var m_originX2:Number;
      
      private var m_originY2:Number;
      
      private var m_movieStep3:MovieClip;
      
      private var m_dstPos:Point;
      
      private var m_posWidth:Number;
      
      private var m_posHeight:Number;
      
      private var m_originWidth:Number;
      
      private var m_originHeight:Number;
      
      private var m_movieHint:MovieClip;
      
      private var m_bitmapHint:ResetBitmap;
      
      private var m_movieFire:MovieClip;
      
      private var m_fireworksWidth:Number;
      
      private var m_fireworksHeight:Number;
      
      private var m_movieArrow:MovieClip;
      
      private var m_arrowWidth:Number;
      
      private var m_arrowHeight:Number;
      
      public function GradualOpenModule()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
         initData();
      }
      
      public static function initGradualOpen() : void
      {
         var _loc1_:int = int(GameData.g_createTime);
         if(_loc1_ > 10000)
         {
            if(1374764400 < _loc1_)
            {
               getInstance();
            }
         }
         else
         {
            GameData.g_createTime++;
         }
      }
      
      public static function getInstance() : GradualOpenModule
      {
         if(!m_instance)
         {
            m_instance = new GradualOpenModule();
         }
         return m_instance;
      }
      
      private function initData() : void
      {
         var _loc1_:OneOpenItem = null;
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propGradualOpen");
         m_infoArr = [];
         for each(var _loc3_:Object in _loc2_)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc1_ = new OneOpenItem();
               _loc1_.openId = _loc3_["OpenId"];
               _loc1_.openLv = _loc3_["OpenLv"];
               _loc1_.buttonType = _loc3_["ButtonType"];
               _loc1_.buttonIndex = _loc3_["ButtonIndex"];
               _loc1_.buttonName = _loc3_["Name"];
               _loc1_.describe = _loc3_["Describe"];
               m_infoArr.push(_loc1_);
            }
            m_infoArr.sort(compare);
         }
         Global.g_LocalEvents.addEventListener("MAX_SOUL_LEVEL_CHANGE",onReceiveLevel);
      }
      
      public function getOpenLevel(param1:int) : int
      {
         for each(var _loc2_:OneOpenItem in m_infoArr)
         {
            if(param1 == _loc2_.openId)
            {
               return _loc2_.openLv;
            }
         }
         return 0;
      }
      
      private function compare(param1:OneOpenItem, param2:OneOpenItem) : int
      {
         return param1.openLv - param2.openLv;
      }
      
      private function onReceiveLevel(param1:LocalEvent) : void
      {
         var _loc2_:OneOpenItem = null;
         var _loc3_:int = int(GameData.me.maxSoulLevel);
         if(_loc3_ == 0)
         {
            return;
         }
         if(m_infoArr[m_targetId])
         {
            _loc2_ = m_infoArr[m_targetId];
            if(_loc3_ >= _loc2_.openLv && !NewGuideControl.getInstance().isInGuide())
            {
               DelayMsgControl.getInstance().pushOutSceneCallback(showButton);
            }
         }
         else
         {
            resetButton(_loc3_);
         }
         if(m_targetId >= m_infoArr.length)
         {
            destroy();
         }
      }
      
      private function showButton() : void
      {
         showPanel();
      }
      
      public function resetButton(param1:int) : void
      {
         var _loc2_:OneOpenItem = null;
         var _loc3_:int = 0;
         var _loc4_:int = int(m_infoArr.length);
         m_targetId = 0;
         while(m_targetId < _loc4_)
         {
            _loc2_ = m_infoArr[m_targetId];
            if(param1 < _loc2_.openLv)
            {
               break;
            }
            m_targetId = m_targetId + 1;
         }
         _loc3_ = m_targetId;
         while(_loc3_ < _loc4_)
         {
            _loc2_ = m_infoArr[_loc3_];
            resetOneButton(_loc2_,false);
            _loc3_++;
         }
         resetMainButton();
         if(m_targetId < m_infoArr.length)
         {
            startLoad();
         }
      }
      
      private function resetMainButton() : void
      {
         var _loc4_:int = 0;
         var _loc1_:OneOpenItem = null;
         if(!m_infoArr[m_targetId])
         {
            return;
         }
         _loc1_ = m_infoArr[m_targetId];
         if(_loc1_.buttonType == 2)
         {
            MainButtonControl.getInstance().setButtonEnabled(_loc1_.buttonIndex,1);
         }
      }
      
      private function resetOneButton(param1:OneOpenItem, param2:Boolean) : void
      {
         if(!param1)
         {
            return;
         }
         switch(param1.buttonType - 1)
         {
            case 0:
               BottomButtonControl.getInstance().setButtonVisible(param1.buttonIndex,param2);
               break;
            case 1:
               if(param2)
               {
                  MainButtonControl.getInstance().setButtonEnabled(param1.buttonIndex,0);
               }
               else
               {
                  MainButtonControl.getInstance().setButtonEnabled(param1.buttonIndex,2);
               }
               break;
            case 2:
               TopButtonControl.getInstance().setButtonVisible(param1.buttonIndex,param2);
         }
      }
      
      private function getButtonPos(param1:int = 0, param2:int = 0) : void
      {
         var _loc3_:DisplayObject = null;
         var _loc5_:Number = 0;
         var _loc4_:Number = 0;
         if(param1 == 0)
         {
            if(m_infoArr[m_targetId])
            {
               param1 = int(m_infoArr[m_targetId].buttonType);
               param2 = int(m_infoArr[m_targetId].buttonIndex);
            }
         }
         switch(param1 - 1)
         {
            case 0:
               _loc3_ = BottomButtonControl.getInstance().getButton(param2);
               _loc5_ = _loc3_.x + _loc3_.parent.x + _loc3_.width / 2;
               _loc4_ = _loc3_.y + _loc3_.parent.y + _loc3_.height / 2;
               break;
            case 1:
               _loc3_ = MainButtonControl.getInstance().getButton(param2);
               _loc5_ = _loc3_.x + _loc3_.parent.x + _loc3_.width / 2;
               _loc4_ = _loc3_.y + _loc3_.parent.y + _loc3_.height / 2;
               break;
            case 2:
               _loc3_ = TopButtonControl.getInstance().getButton(param2);
               _loc5_ = _loc3_.x + _loc3_.width / 2;
               _loc4_ = _loc3_.y + _loc3_.height / 2;
         }
         m_dstPos = new Point(_loc5_,_loc4_);
         m_posWidth = _loc3_.width;
         m_posHeight = _loc3_.height;
      }
      
      private function showMask(param1:Boolean = true) : void
      {
         if(param1)
         {
            m_mask = DisplayTool.getMaskWithRect(m_dstPos.x - m_posWidth / 2,m_dstPos.y - m_posHeight / 2,m_posWidth,m_posHeight);
         }
         else
         {
            m_mask = DisplayTool.getMaskWithRect();
         }
         Global.g_SceneManager.addChildToScene(m_mask,8);
      }
      
      private function hideMask() : void
      {
         MissionModule.getInstance().taskListVisible = true;
         if(m_mask)
         {
            Global.g_SceneManager.removeChildFromScene(m_mask,8);
            m_mask = null;
         }
      }
      
      private function startLoad() : void
      {
         if(!m_isLoading)
         {
            loadSwf("GradualOpen");
         }
      }
      
      public function setPreOpenVisible(param1:Boolean, param2:UIComponent = null) : void
      {
         if(m_preOpenPanel)
         {
            if(param2)
            {
               m_preVisible = m_preOpenPanel.showVisible;
               param2.addEventListener("close",onClose);
            }
            m_preOpenPanel.setVisible(param1);
         }
      }
      
      private function onClose(param1:Event) : void
      {
         setPreOpenVisible(m_preVisible);
      }
      
      private function refreshPreOpenPanel() : void
      {
         if(NewGuideControl.getInstance().isInGuide())
         {
            Global.g_LocalEvents.addEventListener("NEW_GUIDE_OVER",onGuideOver);
            return;
         }
         PopUpControl.switchWindowToTop(m_preOpenPanel);
         m_preOpenPanel.refresh();
      }
      
      private function onGuideOver(param1:LocalEvent) : void
      {
         Global.g_LocalEvents.removeEventListener("NEW_GUIDE_OVER",onGuideOver);
         this.refreshPreOpenPanel();
      }
      
      public function showPanel() : void
      {
         if(!m_infoArr[m_targetId])
         {
            return;
         }
         staticCFG.gradualOpenStopKey = true;
         if(!m_isComplete)
         {
            m_showPanelTobeOpen = true;
            startLoad();
            return;
         }
         this.m_preOpenPanel.setData(m_infoArr[m_targetId + 1]);
         this.resetMainButton();
         MissionModule.getInstance().taskListVisible = false;
         showMovieStep1();
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         m_preOpenPanel = new GradualPreOpen();
         m_preOpenPanel.setData(m_infoArr[m_targetId]);
         this.refreshPreOpenPanel();
         if(m_showPanelTobeOpen)
         {
            showPanel();
         }
         Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMap);
      }
      
      private function onSwitchMap(param1:GameEvent) : void
      {
         this.refreshPreOpenPanel();
      }
      
      public function showMovieStep1() : void
      {
         staticCFG.gradualOpenStopKey = false;
         if(staticCFG.currentFightArea != 0)
         {
            m_targetId = m_targetId + 1;
            return;
         }
         showMask(false);
         if(!m_infoArr[m_targetId])
         {
            return;
         }
         getButtonPos();
         switch(m_infoArr[m_targetId].buttonType)
         {
            case 1:
               playMovieStep3();
               BottomButtonControl.getInstance().addButtonWithMovie(m_infoArr[m_targetId].buttonIndex);
               break;
            case 2:
               playMovieArrow();
               sendGradualOpen();
               resetOneButton(m_infoArr[m_targetId++],true);
               resetMainButton();
               break;
            default:
               hideMask();
               resetOneButton(m_infoArr[m_targetId++],true);
               resetMainButton();
         }
      }
      
      public function showMovieStep2() : void
      {
         m_showPanel.hide();
         m_movieStep1.stop();
         Global.g_SceneManager.removeChildFromScene(m_movieStep1,8);
         if(!m_movieStep2)
         {
            m_movieStep2 = Global.g_ResourcesManager.getResForDisObj("Fla_GradualOpen_SmallBall") as MovieClip;
            m_originX2 = 499 - m_movieStep2.width / 2;
            m_originY2 = 218 - m_movieStep2.height / 2;
         }
         getButtonPos();
         showMask(false);
         var _loc3_:Number = m_dstPos.x - m_movieStep2.width / 2;
         var _loc2_:Number = m_dstPos.y - m_movieStep2.height / 2;
         var _loc1_:Number = Math.sqrt(Math.pow(_loc3_ - m_originX2,2) + Math.pow(_loc2_ - m_originY2,2));
         m_movieStep2.x = m_originX2;
         m_movieStep2.y = m_originY2;
         m_movieStep2.play();
         Global.g_SceneManager.addChildToScene(m_movieStep2,8);
         TweenUtil.tweenTo(m_movieStep2,_loc1_ / 400,{
            "x":_loc3_,
            "y":_loc2_,
            "onComplete":onMovieStepEnd2
         });
      }
      
      private function onMovieStepEnd2(param1:MovieClip) : void
      {
         param1.stop();
         Global.g_SceneManager.removeChildFromScene(param1,8);
         switch(m_infoArr[m_targetId].buttonType)
         {
            case 1:
               playMovieStep3();
               BottomButtonControl.getInstance().addButtonWithMovie(m_infoArr[m_targetId].buttonIndex);
               break;
            case 2:
               playMovieArrow();
               sendGradualOpen();
               resetOneButton(m_infoArr[m_targetId++],true);
               resetMainButton();
               break;
            default:
               hideMask();
               resetOneButton(m_infoArr[m_targetId++],true);
               resetMainButton();
         }
      }
      
      private function playMovieStep3() : void
      {
         if(!m_movieStep3)
         {
            m_movieStep3 = Global.g_ResourcesManager.getResForDisObj("Fla_GradualOpen_MidBall") as MovieClip;
            m_originWidth = m_movieStep3.width;
            m_originHeight = m_movieStep3.height;
         }
         m_movieStep3.x = m_dstPos.x - m_originWidth / 2;
         m_movieStep3.y = m_dstPos.y - m_originHeight / 2;
         Global.g_SceneManager.addChildToScene(m_movieStep3,8);
         m_movieStep3.play();
      }
      
      public function StopMovieStep3() : void
      {
         if(m_movieStep3)
         {
            TweenUtil.tweenTo(m_movieStep3,0.6,{"onComplete":onMovieStepEnd3});
         }
      }
      
      private function onMovieStepEnd3(param1:MovieClip) : void
      {
         Global.g_SceneManager.removeChildFromScene(m_movieStep3,8);
         m_movieStep3.stop();
         sendGradualOpen();
         playMovieHint();
      }
      
      private function playMovieHint() : void
      {
         hideMask();
         if(!m_movieHint)
         {
            m_movieHint = Global.g_ResourcesManager.getResForDisObj("Fla_GradualOpen_Hint") as MovieClip;
            m_bitmapHint = new ResetBitmap();
         }
         m_movieHint.x = m_dstPos.x - m_movieHint.width + 140;
         m_movieHint.y = m_dstPos.y - m_movieHint.height - 20;
         m_bitmapHint.getBitmapDataByStr("Fla_GradualOpen_Hint" + m_infoArr[m_targetId++].openId);
         (m_movieHint["fla_mcHintHolder"] as Sprite).addChild(m_bitmapHint);
         Global.g_SceneManager.addChildToScene(m_movieHint,8);
         m_movieHint.play();
         TweenUtil.tweenTo(m_movieHint,3,{"onComplete":onMovieHintEnd});
         resetMainButton();
      }
      
      public function onMovieHintEnd(param1:MovieClip = null) : void
      {
         if(m_movieHint && m_movieHint.parent)
         {
            m_movieHint.gotoAndStop(1);
            Global.g_SceneManager.removeChildFromScene(m_movieHint,8);
         }
      }
      
      public function playMovieArrow(param1:Number = -100, param2:Number = -100) : void
      {
         hideMask();
         if(!m_movieArrow)
         {
            m_movieArrow = Global.g_ResourcesManager.getResForDisObj("SJ_InstanceView_Arrow") as MovieClip;
            m_arrowWidth = m_movieArrow.width;
            m_arrowHeight = m_movieArrow.height;
         }
         if(param1 != -100 || param2 != -100)
         {
            m_movieArrow.x = param1;
            m_movieArrow.y = param2;
         }
         else
         {
            m_movieArrow.x = m_dstPos.x - m_arrowWidth / 2 - 120;
            m_movieArrow.y = m_dstPos.y - m_arrowHeight / 2 + 20;
         }
         Global.g_SceneManager.addChildToScene(m_movieArrow,8);
         m_movieArrow.play();
         TweenUtil.tweenTo(m_movieArrow,3,{"onComplete":onMovieArrowEnd});
         Global.g_Stage.addEventListener("click",onClickStage);
      }
      
      private function onClickStage(param1:MouseEvent) : void
      {
         Global.g_Stage.removeEventListener("click",onClickStage);
         onMovieArrowEnd();
      }
      
      public function onMovieArrowEnd(param1:MovieClip = null) : void
      {
         if(m_movieArrow && m_movieArrow.parent)
         {
            Global.g_SceneManager.removeChildFromScene(m_movieArrow,8);
            m_movieArrow.stop();
         }
      }
      
      private function sendGradualOpen() : void
      {
         Send.sendGradualOpen(m_infoArr[m_targetId].openId);
      }
      
      override public function destroy() : void
      {
         super.destroy();
         Global.g_LocalEvents.removeEventListener("MAX_SOUL_LEVEL_CHANGE",onReceiveLevel);
         m_infoArr = null;
         m_instance = null;
      }
   }
}

