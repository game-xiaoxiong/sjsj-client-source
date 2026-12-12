package newFunc.redPacket
{
   import animation.ITween;
   import control.TweenControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import uiComponent.text.F_label;
   import utils.DateManage;
   
   public class RedPacketGrid implements ITween
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_txtName:F_label;
      
      private var m_txtTime:F_label;
      
      private var m_btnOpen:SimpleButton;
      
      private var m_mcType:MovieClip;
      
      private var m_data:Object;
      
      private var m_frameTime:int = 0;
      
      public function RedPacketGrid(param1:int, param2:MovieClip)
      {
         super();
         m_content = param2;
         m_index = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_txtName = new F_label(m_content["fla_txtName"]);
         m_txtTime = new F_label(m_content["fla_txtTime"]);
         m_mcType = m_content["fla_mcChannel"];
         m_mcType.gotoAndStop(1);
         this.m_content.addEventListener("click",onOpenClick);
         this.m_content.visible = false;
      }
      
      private function onOpenClick(param1:MouseEvent) : void
      {
         if(this.m_data)
         {
            RedPacketSend.requestOpenRedPacket(this.m_data.id);
         }
      }
      
      public function setData(param1:Object) : void
      {
         if(!param1)
         {
            m_content.visible = false;
            TweenControl.getInstance().removeTween(this);
            return;
         }
         TweenControl.getInstance().addTween(this);
         m_data = param1;
         this.m_txtName.text = param1.playerName;
         this.showTimerTxt();
         m_content.visible = true;
      }
      
      public function refresh(param1:int) : void
      {
         this.m_frameTime += param1;
         if(this.m_frameTime >= 1000)
         {
            showTimerTxt();
            this.m_frameTime = 0;
         }
      }
      
      private function showTimerTxt() : void
      {
         var _loc1_:String = "";
         var _loc3_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc2_:int = this.m_data.time - _loc3_;
         this.m_txtTime.text = DateManage.getInstance().getChangeTimeFormat(_loc2_);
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

