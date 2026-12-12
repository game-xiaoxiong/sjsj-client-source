package ui.evaluate
{
   import Loading.LoadingConf;
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   import utils.ConnectLog;
   import wx.core.UIComponent;
   import wx.utils.StringUtil;
   
   public class EvaluateItem extends UIComponent implements ITween
   {
      
      private var m_content:MovieClip;
      
      private var m_textItemValue:F_label;
      
      private var m_mcItemEvaluate:MovieClip;
      
      private var m_mcEvaluateHolder:MovieClip;
      
      private var m_mcItemNameHolder:MovieClip;
      
      private var m_type:int;
      
      private var m_typeBitmap:Bitmap;
      
      private var m_value:int;
      
      private var m_evaluateBitmap:Bitmap;
      
      private var m_speed:int;
      
      private var m_time:int;
      
      public function EvaluateItem(param1:int)
      {
         this.m_type = param1;
         super();
         initName();
         this.m_content.x = -292;
         this.m_content.y = -190;
         this.addChild(this.m_content);
      }
      
      private function initName() : void
      {
         m_content = Global.g_ResourcesManager.getResForDisObj("Fla_EvaluateItem") as MovieClip;
         m_textItemValue = new F_label(m_content["fla_textItemValue"] as TextField);
         m_mcItemEvaluate = m_content["fla_mcItemEvaluate"] as MovieClip;
         m_mcEvaluateHolder = m_content["fla_mcItemEvaluate"]["fla_mcEvaluateHolder"] as MovieClip;
         m_mcItemNameHolder = m_content["fla_mcItemNameHolder"] as MovieClip;
         m_typeBitmap = new Bitmap(Global.g_ResourcesManager.getResForBitmap(EvaluateData.typeArr[this.m_type]));
         this.m_mcItemNameHolder.addChild(m_typeBitmap);
         this.toBegin();
      }
      
      private function getData() : void
      {
         this.m_value = EvaluateControl.getInstance().data.getItemValue(this.m_type);
         this.m_mcEvaluateHolder.gotoAndPlay(EvaluatePanel.scoreArr[EvaluateControl.getInstance().data.getItemEvaluate(this.m_type)]);
         if(LoadingConf.g_isMobile)
         {
            this.m_mcEvaluateHolder.stop();
         }
         this.m_speed = EvaluateData.speedArr[this.m_type];
      }
      
      public function playValue() : void
      {
         this.getData();
         if(this.m_value > this.m_speed)
         {
            this.m_speed = this.m_value;
         }
         TweenControl.getInstance().addTween(this);
         this.m_time = 0;
         this.m_textItemValue.visible = true;
         this.showValue(0);
      }
      
      public function playEvaluate() : void
      {
         this.m_mcItemEvaluate.gotoAndPlay(1);
         this.m_mcItemEvaluate.visible = true;
         if(LoadingConf.g_isMobile)
         {
            this.addEventListener("enterFrame",handler);
         }
         else
         {
            this.m_mcItemEvaluate.addEventListener("STOP",onEvaluateStop);
         }
         ConnectLog.getInstance().writeLog("playEvaluate");
      }
      
      private function handler(param1:Event) : void
      {
         if(this.m_mcItemEvaluate.currentFrame == this.m_mcItemEvaluate.totalFrames)
         {
            this.removeEventListener("enterFrame",handler);
            this.m_mcItemEvaluate.stop();
            this.dispatchEvent(new Event("complete"));
            trace("onEvaluateStoponEvaluateStoponEvaluateStop11");
            ConnectLog.getInstance().writeLog("onEvaluateStop");
         }
      }
      
      private function onEvaluateStop(param1:Event) : void
      {
         this.dispatchEvent(new Event("complete"));
         this.m_mcItemEvaluate.removeEventListener("STOP",onEvaluateStop);
         trace("onEvaluateStoponEvaluateStoponEvaluateStop12");
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         TweenControl.getInstance().removeTween(this);
      }
      
      public function refresh(param1:int) : void
      {
         this.m_time += param1;
         var _loc2_:int = this.m_time * this.m_speed / 1000;
         if(_loc2_ >= this.m_value)
         {
            TweenControl.getInstance().removeTween(this);
            _loc2_ = this.m_value;
            this.playEvaluate();
         }
         this.showValue(_loc2_);
      }
      
      private function showValue(param1:int) : void
      {
         switch(this.m_type)
         {
            case 0:
            case 2:
            case 3:
            case 4:
               this.m_textItemValue.text = param1.toString();
               break;
            case 1:
               this.m_textItemValue.text = StringUtil.formToTimeString(param1,"小时","分","秒",2);
         }
         ConnectLog.getInstance().writeLog("showValue" + param1.toString());
      }
      
      public function toEnd() : void
      {
         this.getData();
         this.m_textItemValue.visible = true;
         this.showValue(this.m_value);
         this.m_mcItemEvaluate.visible = true;
         this.m_mcItemEvaluate.gotoAndStop(this.m_mcItemEvaluate.totalFrames - 1);
         TweenControl.getInstance().removeTween(this);
      }
      
      public function toBegin() : void
      {
         this.m_textItemValue.visible = false;
         this.m_mcItemEvaluate.visible = false;
         this.m_mcItemEvaluate.gotoAndStop(1);
         TweenControl.getInstance().removeTween(this);
      }
   }
}

