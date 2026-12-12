package ui.evaluate
{
   import Loading.LoadingConf;
   import control.load.ResetBitmap;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   import utils.SWFUtils;
   import wx.utils.StringUtil;
   
   public class TeamEvaluateItem
   {
      
      private static const TIME_ARR:Array = [500,300];
      
      private static const SPEED_ARR:Array = [100,20,100];
      
      private var m_index:int;
      
      private var m_nameStr:String;
      
      private var m_content:MovieClip;
      
      private var m_mcEvaluate:MovieClip;
      
      private var m_mcEvaluateHolder:MovieClip;
      
      private var m_textContent:F_label;
      
      private var m_resetBitmap:ResetBitmap;
      
      private var m_isPlay:Boolean;
      
      public function TeamEvaluateItem(param1:MovieClip, param2:String, param3:int)
      {
         super();
         this.m_content = param1;
         m_nameStr = param2;
         m_index = param3;
         initName();
      }
      
      private function initName() : void
      {
         m_mcEvaluate = m_content["fla_mcEvaluate"] as MovieClip;
         m_mcEvaluateHolder = m_content["fla_mcEvaluate"]["fla_mcEvaluateHolder"] as MovieClip;
         m_mcEvaluate.stop();
         m_mcEvaluate.visible = false;
         m_mcEvaluateHolder.stop();
         m_textContent = new F_label(m_content["fla_textContent"] as TextField);
         m_resetBitmap = new ResetBitmap();
         SWFUtils.replaceDisplayObject(m_content["fla_mcItemName"] as MovieClip,m_resetBitmap);
      }
      
      public function reset() : void
      {
         m_mcEvaluate.stop();
         m_mcEvaluate.visible = false;
         m_mcEvaluateHolder.stop();
         this.m_isPlay = false;
         this.refresh(0);
      }
      
      public function set nameStr(param1:String) : void
      {
         m_nameStr = param1;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         this.m_resetBitmap.getBitmapDataByStr(m_nameStr);
         param1 -= (TIME_ARR[0] + TIME_ARR[1]) * this.m_index;
         if(param1 < 0)
         {
            param1 = 0;
         }
         var _loc3_:int = TeamEvaluateControl.getInstance().evaluateData.getItemValue(m_index);
         if(param1 < TIME_ARR[0])
         {
            _loc4_ = int(SPEED_ARR[this.m_index]);
            if(_loc3_ > _loc4_)
            {
               _loc4_ = _loc3_;
            }
            _loc2_ = _loc4_ * param1 / TIME_ARR[0];
            if(_loc2_ > _loc3_)
            {
               _loc2_ = _loc3_;
            }
            this.showValue(_loc2_);
         }
         else
         {
            this.showValue(_loc3_);
            if(!this.m_isPlay)
            {
               m_isPlay = true;
               this.m_mcEvaluate.visible = true;
               this.m_mcEvaluate.gotoAndPlay(1);
               this.m_mcEvaluateHolder.gotoAndPlay(TeamEvaluateControl.SCORE_ARR[TeamEvaluateControl.getInstance().evaluateData.getItemEvaluate(this.m_index)]);
               if(LoadingConf.g_isMobile)
               {
                  this.m_mcEvaluateHolder.stop();
                  this.m_content.addEventListener("enterFrame",handler);
               }
            }
         }
      }
      
      private function handler(param1:Event) : void
      {
         if(this.m_mcEvaluate.currentFrame == this.m_mcEvaluate.totalFrames)
         {
            this.m_content.removeEventListener("enterFrame",handler);
            this.m_mcEvaluate.stop();
         }
      }
      
      private function showValue(param1:int) : void
      {
         if(this.m_index == 1)
         {
            this.m_textContent.text = StringUtil.formToTimeString(param1,"小时","分","秒",2);
         }
         else
         {
            this.m_textContent.text = param1.toString();
         }
      }
   }
}

