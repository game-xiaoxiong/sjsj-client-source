package utils
{
   import cfg.Global;
   import com.unicom.UnicomRateCount;
   import control.TimeManage;
   import data.LogOnData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.system.Capabilities;
   import flash.system.System;
   import flash.text.TextField;
   import flash.utils.getTimer;
   import ui.base.XyLabel;
   import uiComponent.tip.F_itemTip;
   
   public class FPS extends XyLabel
   {
      
      private const PACKAGE_STR:String = "utils.FPS";
      
      private var m_version:String;
      
      private var m_time:Number;
      
      private var m_frameTime:Number;
      
      private var m_prevFrameTime:Number;
      
      private var m_secondTime:Number;
      
      private var m_prevSecondTime:Number;
      
      private var m_frames:Number = 0;
      
      private var m_fps:String = "...";
      
      private var m_FPS_tf:TextField;
      
      private var m_Version_tf:TextField;
      
      private var m_OtherInfo_tf:TextField;
      
      private var m_Mem_tf:TextField;
      
      private var m_svrVer_tf:TextField;
      
      private var m_tf_Num:int;
      
      private var m_gc:Boolean = false;
      
      private var m_form:Sprite;
      
      private var m_timeData:Date;
      
      private var m_isFirst:Boolean;
      
      private var m_delayTime:MovieClip;
      
      private var m_delayTimeTip:F_itemTip;
      
      private var m_saveDelayTime:int;
      
      public function FPS(param1:String)
      {
         super();
         m_version = param1;
         Init();
      }
      
      private function Init() : void
      {
         filters = ColorTool.BLACK_BORDER;
         setActualSize(200,40);
         mouseEnabled = false;
         m_prevFrameTime = getTimer();
         m_prevSecondTime = getTimer();
         m_FPS_tf = new TextField();
         formatTf(m_FPS_tf);
         addEventListener("enterFrame",onEnterFrame);
         m_Mem_tf = new TextField();
         m_Mem_tf.height = 20;
         m_Mem_tf.y = m_FPS_tf.y + m_FPS_tf.height;
         formatTf(m_Mem_tf);
         m_svrVer_tf = new TextField();
         m_svrVer_tf.height = 40;
         m_svrVer_tf.y = m_Mem_tf.y + m_Mem_tf.height;
         formatTf(m_svrVer_tf);
         m_timeData = DateManage.getInstance().getTime();
      }
      
      public function getOtherInfo() : void
      {
         m_OtherInfo_tf = new TextField();
         formatTf(m_OtherInfo_tf);
         m_OtherInfo_tf.y = m_Mem_tf.y + m_Mem_tf.height + 30;
         m_OtherInfo_tf.multiline = true;
         m_OtherInfo_tf.height = 100;
         m_OtherInfo_tf.htmlText = "分辨率：" + Capabilities.screenResolutionX + "×" + Capabilities.screenResolutionY;
         m_OtherInfo_tf.htmlText = m_OtherInfo_tf.htmlText + "播放器的类型:" + Capabilities.playerType;
         m_OtherInfo_tf.htmlText = m_OtherInfo_tf.htmlText + "当前的操作系统:" + Capabilities.os;
         m_OtherInfo_tf.htmlText = m_OtherInfo_tf.htmlText + "当前播放器是否是debug版本:" + Capabilities.isDebugger;
         m_OtherInfo_tf.htmlText = m_OtherInfo_tf.htmlText + "摄像头和麦克风是否禁止:" + Capabilities.avHardwareDisable;
      }
      
      public function setGC(param1:Boolean) : void
      {
         this.m_gc = param1;
      }
      
      private function formatTf(param1:TextField) : void
      {
         param1.textColor = 16711680;
         param1.width = 200;
         param1.mouseEnabled = false;
         param1.y = m_tf_Num * 15;
         addChild(param1);
         m_tf_Num = m_tf_Num + 1;
      }
      
      private function onEnterFrame(param1:Event) : void
      {
         var _loc2_:Number = NaN;
         m_time = getTimer();
         m_frameTime = m_time - m_prevFrameTime;
         m_secondTime = m_time - m_prevSecondTime;
         if(m_secondTime >= 1000)
         {
            m_fps = m_frames.toString();
            m_saveDelayTime = m_frames;
            m_frames = 0;
            m_prevSecondTime = m_time;
            m_FPS_tf.text = m_fps + " FPS / " + LogOnData.pingResult + "ms";
            _loc2_ = System.totalMemory / 1048576;
            m_Mem_tf.text = "内存:" + _loc2_.toFixed(5) + "M";
            if(m_isFirst == false)
            {
               if(_loc2_ > 300)
               {
                  UnicomRateCount.GetInstance().SendNetErrorLog(903,0,String(int(_loc2_ / 100) * 100));
                  m_isFirst = true;
               }
            }
            m_svrVer_tf.text = "服务器Ver:" + LogOnData.serverVer.toString();
            m_svrVer_tf.appendText("\n服务器时间：" + m_timeData.fullYear + "/" + (m_timeData.month + 1) + "/" + m_timeData.date + "  " + m_timeData.hours + ":" + m_timeData.minutes + ":" + m_timeData.seconds);
            if(m_gc)
            {
               GC.clear();
            }
            if(m_frames < 20)
            {
               Global.g_Stage.quality = "medium";
            }
            else if(m_frames > 25)
            {
               Global.g_Stage.quality = "high";
            }
         }
         else
         {
            m_frames = m_frames + 1;
         }
         m_prevFrameTime = m_time;
      }
      
      private function getNowTime() : String
      {
         var _loc1_:Date = new Date();
         var _loc2_:String = "";
         _loc2_ += _loc1_.getFullYear() + "-";
         _loc2_ += _loc1_.getMonth() + 1 + "-";
         _loc2_ += _loc1_.getDate() + " ";
         _loc2_ += _loc1_.getHours() + ":";
         _loc2_ += _loc1_.getMinutes() + ":";
         return _loc2_ + _loc1_.getSeconds();
      }
      
      public function setDelayTime(param1:MovieClip, param2:F_itemTip) : void
      {
         m_delayTime = param1;
         m_delayTimeTip = param2;
         updateDelayTime();
         m_delayTimeTip.addEventListener("mouseOver",updateTip);
         TimeManage.getInstance().add(60000,updateDelayTime);
      }
      
      private function updateTip(param1:MouseEvent) : void
      {
         updateDelayTime();
      }
      
      private function updateDelayTime() : void
      {
         if(m_delayTime)
         {
            m_delayTimeTip.tipContent = "网络延迟：" + LogOnData.pingResult + "毫秒<br/>帧率：" + m_saveDelayTime.toString() + "帧";
         }
         if(LogOnData.pingResult <= 50)
         {
            m_delayTime.gotoAndStop(4);
         }
         else if(LogOnData.pingResult <= 100)
         {
            m_delayTime.gotoAndStop(3);
         }
         else if(LogOnData.pingResult <= 200)
         {
            m_delayTime.gotoAndStop(2);
         }
         else
         {
            m_delayTime.gotoAndStop(1);
         }
      }
   }
}

