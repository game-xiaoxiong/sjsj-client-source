package ui.room.PK2
{
   import control.compete.CompeteChannelDataControl;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import uiComponent.button.F_button;
   import uiComponent.tip.F_itemTip;
   
   public class PK2ChannelNormal extends AbsChannel
   {
      
      private var m_mcBtnDisable:F_itemTip;
      
      private var m_mcAdvertisement:MovieClip;
      
      private var m_btnLevel:F_button;
      
      public function PK2ChannelNormal(param1:MovieClip, param2:int)
      {
         this.myChannel = param2;
         initName(param1,param2);
         super();
      }
      
      private function initName(param1:MovieClip, param2:int) : void
      {
         m_mcBtnDisable = new F_itemTip(param1["fla_mcBtnDisable" + param2]);
         m_btnLevel = new F_button(param1["fla_btnLevel" + param2]);
         m_mcAdvertisement = param1["fla_mcAdvertisement" + param2];
         m_btnLevel.addEventListener("click",onMouseClick);
         var _loc3_:int = int(PK2ChannelControler.CHANNEL_ARR[param2]);
         var _loc4_:String = CompeteChannelDataControl.getInstance().getChannelInfo(_loc3_);
         m_mcBtnDisable.tipContent = _loc4_;
      }
      
      public function onMouseClick(param1:MouseEvent) : void
      {
         this.dispatchEvent(new LocalEvent("CHANGE_CHANNEL"));
      }
      
      override protected function channelClose() : void
      {
         super.channelClose();
         m_btnLevel.selected = false;
         m_mcAdvertisement.visible = false;
      }
      
      override protected function channelOpen() : void
      {
         super.channelOpen();
         m_btnLevel.selected = true;
         m_mcAdvertisement.visible = true;
      }
      
      override public function update() : void
      {
         var _loc1_:int = PK2ChannelControler.getPKChannel(this.m_channel);
         var _loc2_:Boolean = CompeteChannelDataControl.getInstance().checkCanEnter(_loc1_);
         if(_loc2_)
         {
            this.m_btnLevel.visible = true;
            this.m_mcBtnDisable.visible = false;
         }
         else
         {
            this.m_btnLevel.visible = false;
            this.m_mcBtnDisable.visible = true;
         }
      }
   }
}

