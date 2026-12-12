package ui.godcatch
{
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import net.protocol.godcatch.GodCatchSend;
   import ui.activity.PromptMsgCanCallBack;
   import uiComponent.button.F_button;
   
   public class GodCatchPsychic
   {
      
      private var m_mcView:MovieClip;
      
      private var m_vecItems:Vector.<MovieClip>;
      
      private var m_iPsychicNum:int;
      
      private var m_btnBuy:F_button;
      
      public function GodCatchPsychic(param1:MovieClip)
      {
         super();
         m_mcView = param1;
         initItem();
      }
      
      private function initItem() : void
      {
         var _loc1_:int = 0;
         m_vecItems = new Vector.<MovieClip>();
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            m_vecItems.push(m_mcView["fla_mcItem" + _loc1_]);
            m_vecItems[_loc1_].gotoAndStop(1);
            _loc1_++;
         }
         m_btnBuy = new F_button(m_mcView["fla_btnBuy"]);
         m_btnBuy.addEventListener("click",onClickBuy);
         m_btnBuy.visible = false;
         setPsychicNum(m_iPsychicNum);
      }
      
      private function onClickBuy(param1:MouseEvent) : void
      {
         if(m_iPsychicNum >= 5)
         {
            GodCatchControl.instance.onShowTips("你灵力已经满了，不需要购买");
         }
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack("你确定花费元宝购买灵力","提示",2,sendMsg);
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      private function sendMsg() : void
      {
         GodCatchSend.requestBuyPower();
      }
      
      public function setPsychicNum(param1:int) : void
      {
         var _loc2_:int = 0;
         m_iPsychicNum = param1;
         if(m_vecItems == null)
         {
            return;
         }
         var _loc3_:int = int(m_vecItems.length);
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            if(_loc2_ < m_iPsychicNum)
            {
               m_vecItems[_loc2_].play();
               m_vecItems[_loc2_].visible = true;
            }
            else
            {
               m_vecItems[_loc2_].stop();
               m_vecItems[_loc2_].visible = false;
            }
            _loc2_++;
         }
      }
      
      public function getPsyChicNum() : int
      {
         return m_iPsychicNum;
      }
   }
}

