package render.sceneEffect
{
   import animation.ITween;
   import control.TweenControl;
   import data.mine.MineInfo;
   import flash.display.Sprite;
   import flash.events.Event;
   import ui.base.FProgressBar;
   import utils.DisplayTool;
   import wx.component.Label;
   
   public class CollectView extends Sprite implements ITween
   {
      
      public static var COMPLETE_EVENT:String = "COMPLETE_EVENT";
      
      private var m_titleLabel:Label;
      
      private var m_timeLabel:Label;
      
      private var m_progress:FProgressBar;
      
      private var m_currentTime:int;
      
      private var m_nowValue:int;
      
      private var m_mineInfo:MineInfo;
      
      public var key:int;
      
      public var isUsing:Boolean;
      
      public var isCancel:Boolean = false;
      
      public function CollectView(param1:MineInfo)
      {
         super();
         this.m_mineInfo = param1;
         init();
         reset();
      }
      
      private function init() : void
      {
         m_titleLabel = getOneLabel("正在采集",16773120,0,0);
         m_timeLabel = getOneLabel("",16711680,0,m_titleLabel.y + m_titleLabel.height);
         m_timeLabel.bold = true;
         m_progress = new FProgressBar();
         m_progress.defaultInit(2,0,16711680,120,10);
         m_progress.maxValue = this.m_mineInfo.digTime;
         m_progress.nowValue = this.m_mineInfo.digTime;
         m_progress.x = 0;
         m_progress.y = m_timeLabel.y + m_timeLabel.height;
         addChild(m_progress);
      }
      
      public function destroy() : void
      {
         m_titleLabel = null;
         m_timeLabel = null;
         m_progress = null;
      }
      
      public function interrup() : void
      {
         this.isCancel = true;
         this.stop();
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      private function getOneLabel(param1:String, param2:uint, param3:int, param4:int) : Label
      {
         var _loc5_:Label = null;
         _loc5_ = new Label();
         _loc5_.mouseChildren = false;
         _loc5_.mouseEnabled = false;
         _loc5_.autoSize = false;
         _loc5_.textAlign = "center";
         _loc5_.text = param1;
         _loc5_.fontColor = param2;
         _loc5_.setActualSize(120,22);
         _loc5_.move(param3,param4);
         addChild(_loc5_);
         return _loc5_;
      }
      
      public function reset() : void
      {
         m_currentTime = 0;
         m_nowValue = this.m_mineInfo.digTime;
      }
      
      public function start() : void
      {
         isUsing = true;
         m_timeLabel.text = m_nowValue + "";
         m_progress.nowValue = m_nowValue;
         TweenControl.getInstance().addTween(this);
      }
      
      public function stop() : void
      {
         TweenControl.getInstance().removeTween(this);
         DisplayTool.removeFromStage(this);
         reset();
         isUsing = false;
         if(!isCancel)
         {
            this.dispatchEvent(new Event(COMPLETE_EVENT));
         }
      }
      
      public function refresh(param1:int) : void
      {
         m_currentTime += param1;
         if(m_currentTime >= 1000)
         {
            m_currentTime = 0;
            m_nowValue = m_nowValue - 1;
            m_timeLabel.text = m_nowValue + "";
            m_progress.nowValue = m_nowValue;
            if(m_nowValue <= 0)
            {
               stop();
            }
         }
      }
   }
}

