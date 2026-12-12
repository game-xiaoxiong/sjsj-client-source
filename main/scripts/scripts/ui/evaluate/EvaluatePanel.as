package ui.evaluate
{
   import Loading.LoadingConf;
   import cfg.Global;
   import control.KeyControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.text.TextField;
   import flash.utils.Timer;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import utils.ConnectLog;
   import wx.core.UIComponent;
   
   public class EvaluatePanel extends UIComponent
   {
      
      public static const scoreArr:Array = ["","evaluate1","evaluate2","evaluate3","evaluate4","evaluate5","evaluate6","evaluate7"];
      
      private var m_content:MovieClip;
      
      private var m_mcBackGround:MovieClip;
      
      private var m_btnConfirm:F_button;
      
      private var m_mcTotalEvaluate:MovieClip;
      
      private var m_mcTotalEvaluateHolder:MovieClip;
      
      private var m_textLastTime:F_label;
      
      private var m_itemVec:Vector.<EvaluateItem>;
      
      private var m_playObj:Array;
      
      private var m_curPlayedObj:int;
      
      private var m_evaluateEnergyAdd:EvaluateEnergyAdd;
      
      private var m_timer:Timer;
      
      private var m_lastTime:int;
      
      private var m_getItem:EvaluateGetItem;
      
      private var m_newMode:EvaluateNewMode;
      
      private var m_step:int;
      
      public function EvaluatePanel()
      {
         super();
         this.hasMask = true;
         this.closeByEsc = false;
         initName();
         this.m_content.x = 500;
         this.m_content.y = 260;
         this.addChild(this.m_content);
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_content = Global.g_ResourcesManager.getResForDisObj("Fla_EvaluatePanel") as MovieClip;
         m_mcBackGround = m_content["fla_mcBackGround"] as MovieClip;
         m_btnConfirm = new F_button(m_content["fla_btnConfirm"] as SimpleButton);
         m_mcTotalEvaluate = m_content["fla_mcTotalEvaluate"] as MovieClip;
         m_mcTotalEvaluateHolder = m_content["fla_mcTotalEvaluate"]["fla_mcTotalEvaluateHolder"] as MovieClip;
         m_textLastTime = new F_label(m_content["fla_textLastTime"] as TextField);
         m_itemVec = new Vector.<EvaluateItem>(5);
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            m_itemVec[_loc1_] = new EvaluateItem(_loc1_);
            _loc1_++;
         }
         m_evaluateEnergyAdd = new EvaluateEnergyAdd();
         this.m_content.addChild(this.m_evaluateEnergyAdd);
         this.m_getItem = new EvaluateGetItem();
         this.m_newMode = new EvaluateNewMode();
         this.m_content.addChild(this.m_getItem);
         this.m_content.addChild(this.m_newMode);
      }
      
      public function play() : void
      {
         playInit();
         delayPlayObj();
      }
      
      private function delayPlayObj() : void
      {
         var _loc1_:Timer = new Timer(500,1);
         _loc1_.start();
         _loc1_.addEventListener("timerComplete",onTimerComplete);
      }
      
      private function onTimerComplete(param1:TimerEvent) : void
      {
         (param1.target as Timer).removeEventListener("timerComplete",onTimerComplete);
         (param1.target as Timer).stop();
         playObj();
      }
      
      public function toEnd() : void
      {
         objToEnd();
         while(this.m_playObj[m_curPlayedObj] != null)
         {
            m_curPlayedObj = m_curPlayedObj + 1;
            objToEnd();
         }
      }
      
      private function playInit() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Array = EvaluateControl.getInstance().data.showArray;
         var _loc1_:int = 0;
         m_playObj = [];
         _loc3_ = 0;
         while(_loc3_ < 5)
         {
            if(this.m_itemVec[_loc3_].parent)
            {
               this.m_itemVec[_loc3_].parent.removeChild(this.m_itemVec[_loc3_]);
            }
            _loc3_++;
         }
         this.m_newMode.visible = false;
         this.m_getItem.visible = false;
         if(EvaluateControl.getInstance().data.totalEvaluate == -1)
         {
            this.m_mcTotalEvaluateHolder.visible = false;
         }
         else
         {
            this.m_mcTotalEvaluateHolder.visible = true;
            this.m_mcTotalEvaluateHolder.gotoAndPlay(scoreArr[EvaluateControl.getInstance().data.totalEvaluate]);
            if(LoadingConf.g_isMobile)
            {
               this.m_mcTotalEvaluateHolder.stop();
            }
         }
         for each(_loc2_ in _loc4_)
         {
            if(_loc2_ < 0 || _loc2_ >= 5)
            {
               throw new Error("通关奖励动画中_type范围不对：" + _loc2_);
            }
            this.m_itemVec[_loc2_].y = _loc1_;
            this.m_itemVec[_loc2_].toBegin();
            this.m_content.addChild(this.m_itemVec[_loc2_]);
            _loc1_ += 43;
            m_playObj.push(this.m_itemVec[_loc2_]);
         }
         this.m_mcTotalEvaluate.visible = false;
         m_playObj.push(this.m_mcTotalEvaluate);
         m_evaluateEnergyAdd.visible = false;
         m_evaluateEnergyAdd.showTeamEnergy = EvaluateControl.getInstance().data.showTeam;
         m_evaluateEnergyAdd.y = _loc1_;
         _loc1_ += 50;
         m_playObj.push(m_evaluateEnergyAdd);
         if(EvaluateControl.getInstance().data.showNew)
         {
            this.m_newMode.y = _loc1_;
            _loc1_ += 40;
            m_playObj.push(m_newMode);
         }
         if(EvaluateControl.getInstance().data.showItem)
         {
            this.m_getItem.y = _loc1_;
            _loc1_ += 40;
            m_playObj.push(m_getItem);
         }
         this.m_btnConfirm.visible = false;
         this.m_textLastTime.visible = false;
         this.m_curPlayedObj = 0;
         Global.g_Stage.addEventListener("click",onClick);
      }
      
      private function objToEnd() : void
      {
         var _loc2_:EvaluateItem = null;
         var _loc3_:EvaluateEnergyAdd = null;
         var _loc1_:EvaluateGetItem = null;
         var _loc4_:EvaluateNewMode = null;
         if(this.m_playObj[m_curPlayedObj] == null)
         {
            this.showConfirm();
         }
         else if(this.m_playObj[m_curPlayedObj] is EvaluateItem)
         {
            _loc2_ = this.m_playObj[m_curPlayedObj] as EvaluateItem;
            _loc2_.toEnd();
            _loc2_.removeEventListener("complete",onComplete);
         }
         else if(this.m_playObj[m_curPlayedObj] == this.m_mcTotalEvaluate)
         {
            this.m_mcTotalEvaluate.visible = true;
            this.m_mcTotalEvaluate.gotoAndPlay(this.m_mcTotalEvaluate.totalFrames - 1);
            this.m_mcTotalEvaluate.removeEventListener("STOP",onTotalEvaluateStop);
         }
         else if(this.m_playObj[m_curPlayedObj] is EvaluateEnergyAdd)
         {
            _loc3_ = this.m_playObj[m_curPlayedObj] as EvaluateEnergyAdd;
            _loc3_.visible = true;
            _loc3_.toEnd();
            _loc3_.removeEventListener("complete",onComplete);
         }
         else if(this.m_playObj[m_curPlayedObj] is EvaluateGetItem)
         {
            _loc1_ = this.m_playObj[m_curPlayedObj] as EvaluateGetItem;
            _loc1_.visible = true;
            _loc1_.toEnd();
            _loc1_.removeEventListener("complete",onComplete);
         }
         else if(this.m_playObj[m_curPlayedObj] is EvaluateNewMode)
         {
            _loc4_ = this.m_playObj[m_curPlayedObj] as EvaluateNewMode;
            _loc4_.visible = true;
            _loc4_.toEnd();
            _loc4_.removeEventListener("complete",onComplete);
         }
      }
      
      private function playObj() : void
      {
         var _loc2_:EvaluateItem = null;
         var _loc3_:EvaluateEnergyAdd = null;
         var _loc1_:EvaluateGetItem = null;
         var _loc4_:EvaluateNewMode = null;
         if(this.m_playObj[m_curPlayedObj] == null)
         {
            this.showConfirm();
         }
         else if(this.m_playObj[m_curPlayedObj] is EvaluateItem)
         {
            _loc2_ = this.m_playObj[m_curPlayedObj] as EvaluateItem;
            _loc2_.playValue();
            _loc2_.addEventListener("complete",onComplete);
         }
         else if(this.m_playObj[m_curPlayedObj] == this.m_mcTotalEvaluate)
         {
            this.m_mcTotalEvaluate.visible = true;
            this.m_mcTotalEvaluate.gotoAndPlay(1);
            if(LoadingConf.g_isMobile)
            {
               this.addEventListener("enterFrame",handler);
            }
            else
            {
               this.m_mcTotalEvaluate.addEventListener("STOP",onTotalEvaluateStop);
            }
         }
         else if(this.m_playObj[m_curPlayedObj] is EvaluateEnergyAdd)
         {
            _loc3_ = this.m_playObj[m_curPlayedObj] as EvaluateEnergyAdd;
            _loc3_.visible = true;
            _loc3_.playValue();
            _loc3_.addEventListener("complete",onComplete);
         }
         else if(this.m_playObj[m_curPlayedObj] is EvaluateGetItem)
         {
            _loc1_ = this.m_playObj[m_curPlayedObj] as EvaluateGetItem;
            _loc1_.visible = true;
            _loc1_.playValue();
            _loc1_.addEventListener("complete",onComplete);
         }
         else if(this.m_playObj[m_curPlayedObj] is EvaluateNewMode)
         {
            _loc4_ = this.m_playObj[m_curPlayedObj] as EvaluateNewMode;
            _loc4_.visible = true;
            _loc4_.playValue();
            _loc4_.addEventListener("complete",onComplete);
         }
      }
      
      private function onComplete(param1:Event) : void
      {
         (param1.target as UIComponent).removeEventListener("complete",onComplete);
         this.m_curPlayedObj++;
         this.playObj();
      }
      
      private function onTotalEvaluateStop(param1:Event) : void
      {
         (param1.target as MovieClip).removeEventListener("STOP",onTotalEvaluateStop);
         this.m_curPlayedObj++;
         this.playObj();
         trace("onTotalEvaluateStop onTotalEvaluateStop STOP");
      }
      
      private function handler(param1:Event) : void
      {
         if(this.m_mcTotalEvaluate.currentFrame == this.m_mcTotalEvaluate.totalFrames)
         {
            this.removeEventListener("enterFrame",handler);
            this.m_mcTotalEvaluate.stop();
            this.m_mcTotalEvaluateHolder.stop();
            this.m_curPlayedObj++;
            this.playObj();
            trace("onTotalEvaluateStop onTotalEvaluateStop enter frame");
            ConnectLog.getInstance().writeLog("onTotalEvaluateStop");
         }
      }
      
      public function showConfirm() : void
      {
         Global.g_Stage.removeEventListener("click",onClick);
         this.m_btnConfirm.visible = true;
         this.m_step = 2;
         this.m_textLastTime.visible = true;
         m_lastTime = EvaluateControl.getInstance().countDownTime;
         this.m_textLastTime.text = m_lastTime.toString();
         this.m_btnConfirm.addEventListener("click",onConfirm);
         this.setTimer();
      }
      
      private function setTimer() : void
      {
         this.removeTimer();
         this.m_timer = new Timer(1000);
         this.m_timer.start();
         this.m_timer.addEventListener("timer",onTimer);
      }
      
      private function removeTimer() : void
      {
         if(this.m_timer)
         {
            this.m_timer.stop();
            this.m_timer.removeEventListener("timer",onTimer);
            this.m_timer = null;
         }
      }
      
      private function onTimer(param1:TimerEvent) : void
      {
         m_lastTime -= 1;
         if(m_lastTime >= 0)
         {
            this.m_textLastTime.text = m_lastTime.toString();
         }
         else
         {
            this.onConfirm(null);
            this.removeTimer();
         }
      }
      
      public function onKeyDown(param1:int) : void
      {
         switch(param1 - 74)
         {
            case 0:
               if(m_step != 1)
               {
                  this.dispatchEvent(new Event("complete"));
               }
         }
      }
      
      override public function show() : void
      {
         super.show();
         KeyControl.addKeyDownListener(onKeyDown);
         m_step = 1;
      }
      
      override public function hide() : void
      {
         super.hide();
         this.removeTimer();
         KeyControl.removeKeyDownListener(onKeyDown);
         m_getItem.toBegin();
         m_newMode.toBegin();
      }
      
      private function onConfirm(param1:MouseEvent) : void
      {
         this.dispatchEvent(new Event("complete"));
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         this.toEnd();
      }
   }
}

