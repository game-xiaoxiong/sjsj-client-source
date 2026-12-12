package control.tip
{
   import animation.ITween;
   import cfg.Global;
   import cfg.constCFG;
   import control.AbsSceneManager;
   import control.TweenControl;
   import control.mouse.icon.AbsIcon;
   import data.AbsIconData;
   import flash.events.EventDispatcher;
   import flash.geom.Point;
   import render.tip.ViewTip;
   import ui.properties.TypeSetting;
   
   public final class TipControl extends EventDispatcher implements ITween, ITipControl
   {
      
      private static var g_instance:TipControl;
      
      private var m_currentTime:int = 0;
      
      private var m_isShow:Boolean;
      
      private var m_view:ViewTip;
      
      private var m_otherView:ViewTip;
      
      private var m_otherIcon:AbsIcon;
      
      private var m_otherData:AbsIconData;
      
      private var m_ITip:ITipable;
      
      public function TipControl()
      {
         super();
         if(Boolean(g_instance))
         {
            throw Error("单例获取！");
         }
         this.init();
      }
      
      public static function getInstance() : TipControl
      {
         if(!g_instance)
         {
            g_instance = new TipControl();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         this.m_view = new ViewTip();
         this.m_otherView = new ViewTip();
         this.m_otherView.tipWidth = 1;
         this.m_view.setStyleSheet(TypeSetting.getCSS());
      }
      
      public function showTip(param1:ITipable) : void
      {
         if(param1.tipContent == "")
         {
            return;
         }
         this.m_ITip = param1;
         TweenControl.getInstance().addTween(this);
      }
      
      public function showDoubleTip(param1:ITipable, param2:AbsIconData) : void
      {
         if(param1.tipContent == "")
         {
            return;
         }
         this.m_ITip = param1;
         this.m_otherData = param2;
         if(!this.m_otherData)
         {
            TweenControl.getInstance().addTween(this);
            return;
         }
         if(!this.m_otherIcon)
         {
            this.m_otherIcon = new AbsIcon(this.m_otherData,this);
         }
         else
         {
            this.m_otherIcon.update(this.m_otherData);
         }
         var _loc3_:ITipable = this.m_otherIcon;
         this.m_otherView.tipWidth = _loc3_.tipWidth;
         this.m_otherView.tipContent = _loc3_.tipContent;
         this.m_otherView.tipImgs = _loc3_.tipImgs;
         TweenControl.getInstance().addTween(this);
      }
      
      private function showTipWithoutDelay() : void
      {
         this.m_view.tipWidth = this.m_ITip.tipWidth;
         this.m_view.setTextXY(this.m_ITip.textXY);
         this.m_view.tipContent = this.m_ITip.tipContent;
         this.m_view.tipImgs = this.m_ITip.tipImgs;
         Global.g_SceneManager.addChildToScene(this.m_view,AbsSceneManager.LAYER_TOP);
         this.setViewPoint();
         this.m_isShow = true;
      }
      
      private function setViewPoint() : void
      {
         var _loc1_:Point = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc2_:Number = Global.g_Stage.mouseX + 5;
         var _loc3_:Number = Global.g_Stage.mouseY + 20;
         if(Boolean(this.m_otherData) && this.m_view.height < this.m_otherView.height)
         {
            _loc4_ = this.m_otherView.height;
         }
         else
         {
            _loc4_ = this.m_view.height;
         }
         if(Boolean(this.m_ITip.target) && Boolean(this.m_ITip.direction == 1) && Boolean(this.m_ITip.target.parent))
         {
            _loc1_ = this.m_ITip.target.parent.localToGlobal(new Point(this.m_ITip.target.x,this.m_ITip.target.y));
            _loc2_ = _loc1_.x + (this.m_ITip.target.width - this.m_view.width) / 2;
            _loc3_ = _loc1_.y - _loc4_ - 5;
         }
         if(Boolean(this.m_otherData))
         {
            _loc5_ = constCFG.VIEW_WIDTH - this.m_view.width - this.m_otherView.width - 3;
         }
         else
         {
            _loc5_ = constCFG.VIEW_WIDTH - this.m_view.width;
         }
         if(_loc2_ < 0)
         {
            _loc2_ = 0;
         }
         else if(_loc2_ > _loc5_)
         {
            _loc2_ = _loc5_;
         }
         if(_loc3_ < 0)
         {
            _loc3_ = 0;
         }
         else if(_loc3_ > constCFG.VIEW_HEIGHT - _loc4_)
         {
            _loc3_ = constCFG.VIEW_HEIGHT - _loc4_;
         }
         this.m_view.x = _loc2_;
         this.m_view.y = _loc3_;
         if(Boolean(this.m_otherData))
         {
            this.m_otherView.x = this.m_view.x + this.m_view.width + 3;
            this.m_otherView.y = this.m_view.y;
         }
         if(Boolean(this.m_otherData))
         {
            Global.g_SceneManager.addChildToScene(this.m_otherView,AbsSceneManager.LAYER_ALERT);
         }
      }
      
      public function hideTip() : void
      {
         TweenControl.getInstance().removeTween(this);
         this.m_currentTime = 0;
         this.m_isShow = false;
         if(Boolean(this.m_view.parent))
         {
            this.m_view.parent.removeChild(this.m_view);
         }
         if(Boolean(this.m_otherView.parent))
         {
            this.m_otherView.parent.removeChild(this.m_otherView);
         }
         this.m_view.clear();
         this.m_otherView.clear();
         this.m_otherData = null;
      }
      
      public function updateTip(param1:ITipable) : void
      {
         if(!this.m_isShow || this.m_ITip != param1)
         {
            return;
         }
         this.m_view.tipWidth = this.m_ITip.tipWidth;
         this.m_view.tipContent = this.m_ITip.tipContent;
         this.m_view.tipImgs = this.m_ITip.tipImgs;
         this.setViewPoint();
      }
      
      public function refresh(param1:int) : void
      {
         this.m_currentTime += param1;
         if(this.m_currentTime < this.m_ITip.delay)
         {
            return;
         }
         if(!this.m_isShow)
         {
            this.showTipWithoutDelay();
         }
         if(this.m_ITip.isDynamic)
         {
            this.m_ITip.refresh(param1);
         }
         else
         {
            TweenControl.getInstance().removeTween(this);
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
   }
}

