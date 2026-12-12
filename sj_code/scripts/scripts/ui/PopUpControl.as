package ui
{
   import cfg.Global;
   import cfg.constCFG;
   import cfg.staticCFG;
   import control.AbsSceneManager;
   import control.TimeManage;
   import control.mouse.IMInteractive;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.utils.getQualifiedClassName;
   import module.StaticModule;
   import ui.prompt.BasicPrompt;
   import ui.sceneMovie.Darkening;
   import ui.sceneMovie.ScaleEffect;
   import uiComponent.window.ResetUIComponent;
   import wx.component.TitleWindow;
   import wx.core.UIComponent;
   
   public class PopUpControl
   {
      
      private static var mask:Sprite;
      
      private static var m_mainUI:UIComponent;
      
      private static var m_ceilUI:UIComponent;
      
      private static var m_theShowUi:UIComponent;
      
      private static var windows:Array = [];
      
      private static var exclusiveWin:Array = [];
      
      private static var windowsHasModalList:Array = [];
      
      private static var isShow:Boolean = true;
      
      private static var m_openEff:Boolean = false;
      
      private static var exclusiveChange:Boolean = false;
      
      private static var activateArr:Array = [];
      
      private static var m_needShowAfterPassArr:Array = [];
      
      public function PopUpControl()
      {
         super();
      }
      
      public static function addAlertWinPopUp(param1:TitleWindow) : void
      {
         param1.layer = AbsSceneManager.LAYER_ALERT;
         param1.x = (constCFG.VIEW_WIDTH - param1.width) / 2;
         param1.y = (constCFG.VIEW_HEIGHT - param1.height) / 2;
         addPopUp(param1,null,true);
      }
      
      public static function addPopUp(param1:UIComponent, param2:DisplayObjectContainer = null, param3:Boolean = false, param4:Object = null, param5:Number = 0.5, param6:Function = null, param7:Function = null, param8:Function = null, param9:Function = null) : void
      {
         if(param1.isPopUp == false)
         {
            param1.visible = true;
            param1.playAllMovieClips();
            if(param3 == true)
            {
               param1.hasMask = true;
            }
            if(param1.exclusiveType != UIComponent.EXCLUSIVE_NORMAL && param1.exclusiveType != UIComponent.EXCLUSIVE_AFTERPASS)
            {
               param1.hasMask = false;
            }
            param1.isPopUp = true;
            param1.owner = param2;
            windows.push(param1);
            switch(param1.exclusiveType)
            {
               case UIComponent.EXCLUSIVE_FULLSCREEN:
               case UIComponent.EXCLUSIVE_MAIN:
               case UIComponent.EXCLUSIVE_NEEDMAIN:
                  if(param1.exclusiveType != UIComponent.EXCLUSIVE_NORMAL)
                  {
                     pushExclusiveWin(param1);
                  }
                  if(m_openEff)
                  {
                     Darkening.start();
                     Darkening.openWindow(openWindow,param1);
                  }
                  else
                  {
                     openWindow(param1);
                  }
                  break;
               case UIComponent.EXCLUSIVE_AFTERPASS:
               case UIComponent.EXCLUSIVE_NORMAL:
                  openWindow(param1);
                  if(param1.isScaleEff && m_openEff)
                  {
                     ScaleEffect.openWind(param1);
                  }
            }
         }
      }
      
      private static function pushExclusiveWin(param1:UIComponent) : void
      {
         exclusiveChange = true;
         var _loc2_:int = exclusiveWin.indexOf(param1);
         if(exclusiveWin.indexOf(param1) != -1)
         {
            exclusiveWin.splice(_loc2_,1);
         }
         exclusiveWin.push(param1);
      }
      
      private static function spliceExclusiveWin(param1:int) : void
      {
         exclusiveChange = true;
         exclusiveWin.splice(param1,1);
      }
      
      private static function openWindow(param1:Object) : void
      {
         var _loc2_:UIComponent = param1 as UIComponent;
         if(Boolean(_loc2_))
         {
            if(_loc2_.exclusiveType == UIComponent.EXCLUSIVE_MAIN)
            {
               m_mainUI = _loc2_;
            }
            if(_loc2_.hasMask)
            {
               creatMask();
               Global.g_SceneManager.addChildToScene(mask,_loc2_.layer);
               windowsHasModalList.push(true);
            }
            else
            {
               windowsHasModalList.push(false);
            }
            Global.g_SceneManager.addChildToScene(_loc2_,_loc2_.layer);
         }
         resetExclusiveWin(_loc2_);
      }
      
      private static function creatMask() : void
      {
         if(!mask)
         {
            mask = new Sprite();
            mask.graphics.beginFill(0,0.5);
            mask.graphics.drawRect(0,0,constCFG.VIEW_WIDTH,constCFG.VIEW_HEIGHT);
            mask.graphics.endFill();
            if(isShow == false)
            {
               hideMask();
            }
         }
         if(Boolean(mask.parent))
         {
            mask.parent.removeChild(mask);
         }
      }
      
      public static function centerPopUp(param1:UIComponent) : void
      {
         var _loc2_:Point = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         if(Boolean(param1.owner))
         {
            _loc3_ = param1.owner.width;
            _loc4_ = param1.owner.height;
            _loc5_ = (_loc3_ - param1.width) / 2;
            _loc6_ = (_loc4_ - param1.height) / 2;
            _loc2_ = new Point(_loc5_,_loc6_);
            _loc2_ = param1.owner.localToGlobal(_loc2_);
            param1.move(_loc2_.x,_loc2_.y);
         }
         else
         {
            _loc3_ = int(constCFG.VIEW_WIDTH);
            _loc4_ = int(constCFG.VIEW_HEIGHT);
            _loc5_ = (_loc3_ - param1.width) / 2;
            _loc6_ = (_loc4_ - param1.height) / 2;
            param1.move(_loc5_,_loc6_);
         }
      }
      
      public static function isModal() : Boolean
      {
         return Boolean(mask) && Boolean(mask.parent);
      }
      
      public static function hideMask() : void
      {
         isShow = false;
         if(!mask)
         {
            return;
         }
         mask.mouseChildren = false;
         mask.mouseEnabled = false;
         mask.visible = false;
      }
      
      public static function showMask() : void
      {
         isShow = true;
         if(!mask)
         {
            return;
         }
         mask.mouseChildren = true;
         mask.mouseEnabled = true;
         mask.visible = true;
      }
      
      public static function toShow(param1:UIComponent) : void
      {
         if(param1 == m_ceilUI)
         {
            return;
         }
         m_ceilUI = param1;
         param1.visible = true;
         param1.playAllMovieClips();
         activateArr[param1] = param1;
      }
      
      public static function toHide(param1:UIComponent) : void
      {
         if(param1.exclusiveType == UIComponent.EXCLUSIVE_MAIN)
         {
            if(staticCFG.isCommonArea())
            {
               return;
            }
         }
         if(param1.visible)
         {
            param1.visible = false;
            activateArr[param1] = null;
            param1.stopAllMovieClips2();
         }
      }
      
      public static function removePopUp(param1:UIComponent, param2:Object = null, param3:Number = 0.5, param4:Function = null, param5:Function = null, param6:Function = null, param7:Function = null) : void
      {
         var _loc8_:int = 0;
         var _loc9_:Sprite = null;
         if(param1 is BasicPrompt)
         {
            if(!(param1 as BasicPrompt).autoClose)
            {
               return;
            }
         }
         param1.visible = false;
         if(param1.exclusiveType != UIComponent.EXCLUSIVE_NORMAL)
         {
            _loc8_ = exclusiveWin.indexOf(param1);
            if(_loc8_ > -1)
            {
               spliceExclusiveWin(_loc8_);
            }
            if(m_openEff)
            {
               Darkening.openWindow(null,null);
               Darkening.start();
            }
            defaultComplete(param1);
         }
         else if(param1.isScaleEff && m_openEff)
         {
            ScaleEffect.closeWind(param1,defaultComplete);
         }
         else
         {
            defaultComplete(param1);
         }
         param1.stopAllMovieClips2();
      }
      
      public static function toShowMainUI() : void
      {
         if(Boolean(m_mainUI))
         {
            toShow(m_mainUI);
         }
      }
      
      private static function resetExclusiveWin(param1:UIComponent = null, param2:Boolean = false) : void
      {
         var _loc3_:int = 0;
         var _loc4_:UIComponent = null;
         var _loc5_:Boolean = false;
         if(!exclusiveChange && !param2)
         {
            return;
         }
         exclusiveChange = false;
         _loc3_ = int(exclusiveWin.length);
         while(_loc3_ >= 0)
         {
            _loc4_ = exclusiveWin[_loc3_];
            if(_loc3_ == exclusiveWin.length - 1)
            {
               m_theShowUi = _loc4_;
               if(_loc4_ is ResetUIComponent)
               {
                  _loc5_ = (_loc4_ as ResetUIComponent).loadCompleted;
                  if(_loc5_ == false)
                  {
                     TimeManage.getInstance().add(500,hideOtherUI);
                  }
               }
               else
               {
                  _loc5_ = true;
               }
               toShow(_loc4_);
            }
            else if(_loc5_)
            {
               toHide(_loc4_);
            }
            _loc3_--;
         }
         if(exclusiveWin.length > 0)
         {
            switch((exclusiveWin[exclusiveWin.length - 1] as UIComponent).exclusiveType)
            {
               case UIComponent.EXCLUSIVE_NEEDMAIN:
                  toShow(m_mainUI);
                  switchToTop(exclusiveWin[exclusiveWin.length - 1]);
                  break;
               case UIComponent.EXCLUSIVE_FULLSCREEN:
                  if(_loc5_)
                  {
                     toHide(m_mainUI);
                  }
                  break;
               case UIComponent.EXCLUSIVE_MAIN:
                  toShow(m_mainUI);
            }
         }
         if(exclusiveWin.length == 0 && m_mainUI != null)
         {
            addPopUp(m_mainUI);
         }
      }
      
      private static function hideOtherUI() : void
      {
         if(m_theShowUi is ResetUIComponent)
         {
            if((m_theShowUi as ResetUIComponent).loadCompleted)
            {
               resetExclusiveWin(m_theShowUi,true);
               TimeManage.getInstance().remove(hideOtherUI);
            }
         }
         else
         {
            TimeManage.getInstance().remove(hideOtherUI);
         }
      }
      
      public static function checkIsTop(param1:UIComponent) : Boolean
      {
         var _loc2_:UIComponent = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         while(_loc4_ < windows.length)
         {
            if((windows[_loc4_] as UIComponent).layer >= _loc3_ && (windows[_loc4_] as UIComponent).isSideBar == false)
            {
               _loc2_ = windows[_loc4_];
               _loc3_ = (windows[_loc4_] as UIComponent).layer;
            }
            _loc4_++;
         }
         return _loc2_ == param1;
      }
      
      private static function defaultComplete(param1:Object) : void
      {
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Boolean = false;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc3_:UIComponent = param1 as UIComponent;
         if(_loc3_ is IMInteractive)
         {
            if(StaticModule.mouseControl.getCurrentDragThing() === _loc3_)
            {
               StaticModule.mouseControl.forceToClearDragingThing();
            }
         }
         _loc2_ = windows.indexOf(_loc3_);
         if(Boolean(mask) && Boolean(mask.parent))
         {
            _loc6_ = false;
            _loc5_ = windowsHasModalList.length - 1;
            while(_loc5_ >= 0)
            {
               if(Boolean(windowsHasModalList[_loc5_]))
               {
                  if(_loc5_ == 0 && windows[_loc5_] == _loc3_)
                  {
                     _loc6_ = false;
                     break;
                  }
                  if(windows[_loc5_] != _loc3_)
                  {
                     _loc7_ = DisplayObject(windows[_loc5_]).parent.getChildIndex(windows[_loc5_]);
                     _loc8_ = DisplayObject(mask).parent.getChildIndex(mask);
                     if(_loc8_ < _loc7_ && DisplayObject(mask).parent == DisplayObject(windows[_loc5_]).parent)
                     {
                        DisplayObject(windows[_loc5_]).parent.addChildAt(mask,_loc7_ - 1);
                     }
                     else
                     {
                        DisplayObject(windows[_loc5_]).parent.addChildAt(mask,_loc7_);
                     }
                     _loc6_ = true;
                     break;
                  }
               }
               _loc5_--;
            }
            if(_loc6_ == false)
            {
               mask.parent.removeChild(mask);
            }
         }
         if(_loc2_ > -1)
         {
            windows.splice(_loc2_,1);
            windowsHasModalList.splice(_loc2_,1);
         }
         Global.g_SceneManager.removeChildFromScene(_loc3_,_loc3_.layer);
         var _loc4_:DisplayObjectContainer = DisplayObject(_loc3_).parent;
         if(_loc4_ != null && _loc4_.contains(_loc3_))
         {
            _loc3_.isPopUp = true;
         }
         else
         {
            _loc3_.isPopUp = false;
            _loc3_.owner = null;
            _loc3_.destroy();
         }
         resetExclusiveWin();
      }
      
      public static function closeFromTop() : Boolean
      {
         return false;
      }
      
      public static function switchToTop(param1:UIComponent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Boolean = false;
         if(param1.isPopUp && windows.length > 1)
         {
            _loc2_ = windows.indexOf(param1);
            if(_loc2_ == windows.length - 1)
            {
               return;
            }
            if(_loc2_ > -1)
            {
               windows[_loc2_] = windows[windows.length - 1];
               _loc3_ = Boolean(windowsHasModalList[_loc2_]);
               windowsHasModalList[_loc2_] = windowsHasModalList[windows.length - 1];
               windows.pop();
               windowsHasModalList.pop();
               windows.push(param1);
               windowsHasModalList.push(_loc3_);
               if(_loc3_)
               {
                  creatMask();
                  Global.g_SceneManager.addChildToScene(mask,param1.layer);
               }
               param1.parent.addChildAt(param1,param1.parent.numChildren - 1);
            }
         }
      }
      
      public static function switchWindowToTop(param1:UIComponent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Boolean = false;
         if(param1.isPopUp && windows.length > 1)
         {
            _loc2_ = windows.indexOf(param1);
            if(_loc2_ == windows.length - 1)
            {
               return;
            }
            if(_loc2_ > -1)
            {
               windows[_loc2_] = windows[windows.length - 1];
               _loc3_ = Boolean(windowsHasModalList[_loc2_]);
               windowsHasModalList[_loc2_] = windowsHasModalList[windows.length - 1];
               windows.pop();
               windowsHasModalList.pop();
               windows.push(param1);
               windowsHasModalList.push(_loc3_);
               if(_loc3_)
               {
                  creatMask();
                  Global.g_SceneManager.addChildToScene(mask,param1.layer);
               }
               param1.parent.addChildAt(param1,param1.parent.numChildren - 1);
            }
         }
      }
      
      public static function showNeedPassPanel() : void
      {
         while(m_needShowAfterPassArr.length > 0)
         {
            (m_needShowAfterPassArr.pop() as UIComponent).show();
         }
      }
      
      public static function closeAllPopUpPanel() : void
      {
         var _loc1_:UIComponent = null;
         var _loc2_:int = int(windows.length);
         var _loc3_:int = _loc2_;
         while(_loc3_ > 0)
         {
            _loc1_ = windows[_loc3_ - 1];
            if(Boolean(_loc1_))
            {
               if(_loc1_.closeByEsc != false)
               {
                  if(_loc1_ is TitleWindow)
                  {
                     if(!(_loc1_ is BasicPrompt && !(_loc1_ as BasicPrompt).autoClose))
                     {
                        TitleWindow(_loc1_).windowClose();
                     }
                  }
                  else if(_loc1_.exclusiveType == UIComponent.EXCLUSIVE_AFTERPASS)
                  {
                     m_needShowAfterPassArr.push(_loc1_);
                     removePopUp(_loc1_);
                  }
                  else if(_loc1_.exclusiveType == UIComponent.EXCLUSIVE_NORMAL)
                  {
                     removePopUp(_loc1_);
                  }
               }
            }
            _loc3_--;
         }
      }
      
      public static function isWindowInShow(param1:String) : Boolean
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < windows.length)
         {
            if(getQualifiedClassName(windows[_loc2_]) == param1)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      public static function findSameTypePopupWindow(param1:Class) : UIComponent
      {
         var _loc2_:UIComponent = null;
         var _loc3_:int = int(windows.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = windows[_loc4_];
            if(_loc2_ is param1)
            {
               return _loc2_;
            }
            _loc4_++;
         }
         return null;
      }
   }
}

