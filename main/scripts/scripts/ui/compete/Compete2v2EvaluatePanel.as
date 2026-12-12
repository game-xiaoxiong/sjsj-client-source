package ui.compete
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import control.compete.CompeteModule;
   import control.compete.CompeteViewControl;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import ui.base.BitmapNumber;
   import uiComponent.text.F_playerName;
   import utils.SWFUtils;
   import wx.core.UIComponent;
   
   public class Compete2v2EvaluatePanel extends UIComponent implements ITween
   {
      
      private var m_content:MovieClip;
      
      private var m_textWinnerName:F_playerName;
      
      private var m_playerItemVec:Vector.<CompeteEvaluatePlayerItem>;
      
      private var m_countDownTime:int;
      
      private var m_countBitmap:BitmapNumber;
      
      public function Compete2v2EvaluatePanel()
      {
         super();
         this.layer = 9;
         m_playerItemVec = new Vector.<CompeteEvaluatePlayerItem>();
         initName();
         this.addChild(this.m_content);
      }
      
      private function initName() : void
      {
         m_content = Global.g_ResourcesManager.getResForDisObj("Fla_Compete2v2_EvaluatePanel") as MovieClip;
         m_textWinnerName = new F_playerName(m_content["fla_textWinnerName"] as TextField);
         m_countBitmap = new BitmapNumber("fla_number",35);
         m_countBitmap.length = 1;
         SWFUtils.replaceDisplayObject(m_content["fla_mcNumber"],m_countBitmap);
         m_playerItemVec.push(new CompeteEvaluatePlayerItem(m_content["fla_mcPlayer1"] as MovieClip,1,2));
         m_playerItemVec.push(new CompeteEvaluatePlayerItem(m_content["fla_mcPlayer2"] as MovieClip,2,2));
         m_playerItemVec.push(new CompeteEvaluatePlayerItem(m_content["fla_mcPlayer4"] as MovieClip,-1,2));
         m_playerItemVec.push(new CompeteEvaluatePlayerItem(m_content["fla_mcPlayer5"] as MovieClip,-2,2));
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      override public function destroy() : void
      {
         TweenControl.getInstance().removeTween(this);
      }
      
      public function refresh(param1:int) : void
      {
         var _loc3_:CompeteEvaluatePlayerItem = null;
         var _loc2_:Boolean = false;
         m_countBitmap.visible = false;
         for each(_loc3_ in this.m_playerItemVec)
         {
            _loc3_.refresh(param1);
            if(_loc3_.animationOver)
            {
               _loc2_ = true;
            }
         }
         if(_loc2_)
         {
            m_countDownTime -= param1;
            this.m_countBitmap.visible = true;
            this.m_countBitmap.number = int(m_countDownTime / 1000);
            if(m_countDownTime < 0)
            {
               CompeteViewControl.getInstance().hideCompete2v2Evaluate();
            }
         }
      }
      
      public function play() : void
      {
         var _loc1_:CompeteEvaluatePlayerItem = null;
         TweenControl.getInstance().addTween(this);
         if(CompeteModule.getInstance().competeEvaluateData.winner)
         {
            m_textWinnerName.update(CompeteModule.getInstance().competeEvaluateData.winner.playerData);
         }
         for each(_loc1_ in this.m_playerItemVec)
         {
            _loc1_.clear();
         }
         m_countDownTime = CompeteModule.getInstance().competeCountDownTime * 1000;
      }
   }
}

