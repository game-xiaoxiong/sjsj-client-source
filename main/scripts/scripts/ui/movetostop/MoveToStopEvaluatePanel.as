package ui.movetostop
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import event.GameEvent;
   import flash.display.MovieClip;
   import ui.base.BitmapNumber;
   import utils.SWFUtils;
   import wx.core.UIComponent;
   
   public class MoveToStopEvaluatePanel extends UIComponent implements ITween
   {
      
      private var m_content:MovieClip;
      
      private var m_playerItemVec:Vector.<MoveToStopEvaluatePlayerItem>;
      
      private var m_countDownTime:int;
      
      private var m_countBitmap:BitmapNumber;
      
      private var m_mcWinner:MovieClip;
      
      public function MoveToStopEvaluatePanel()
      {
         super();
         this.layer = 9;
         m_playerItemVec = new Vector.<MoveToStopEvaluatePlayerItem>();
         initName();
         this.addChild(this.m_content);
      }
      
      protected function initName() : void
      {
         var _loc1_:int = 0;
         m_content = Global.g_ResourcesManager.getResForDisObj("SJ_MoveToStop_Evaluate_MainUI") as MovieClip;
         m_countBitmap = new BitmapNumber("fla_number",35);
         m_countBitmap.length = 1;
         SWFUtils.replaceDisplayObject(m_content["fla_mcNumber"],m_countBitmap);
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_playerItemVec.push(new MoveToStopEvaluatePlayerItem(m_content["fla_mcPlayer" + (_loc1_ + 1)] as MovieClip,_loc1_ + 1));
            m_playerItemVec[_loc1_].clear();
            _loc1_++;
         }
         m_mcWinner = m_content["fla_mcWinner"];
      }
      
      override public function show() : void
      {
         super.show();
         if(m_mcWinner)
         {
            m_mcWinner.gotoAndPlay(1);
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc3_:MoveToStopEvaluatePlayerItem = null;
         if(m_countBitmap == null)
         {
            return;
         }
         var _loc2_:Boolean = false;
         m_countBitmap.visible = false;
         for each(_loc3_ in this.m_playerItemVec)
         {
            _loc3_.showData();
            _loc2_ = true;
         }
         if(_loc2_)
         {
            m_countDownTime -= param1;
            this.m_countBitmap.visible = true;
            this.m_countBitmap.number = int(m_countDownTime / 1000);
            if(m_countDownTime < 0)
            {
               MoveToStopControll.instance.hideMoveToStopEvaluate();
               Global.g_NetEvents.dispatchEvent(new GameEvent("gameLeaveInstance"));
            }
         }
      }
      
      override public function destroy() : void
      {
         var _loc1_:MoveToStopEvaluatePlayerItem = null;
         TweenControl.getInstance().removeTween(this);
         for each(_loc1_ in this.m_playerItemVec)
         {
            _loc1_.clear();
         }
      }
      
      public function play() : void
      {
         TweenControl.getInstance().addTween(this);
         m_countDownTime = 6000;
      }
   }
}

