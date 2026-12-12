package ui.chat.suosa
{
   import animation.ITween;
   import control.TweenControl;
   import control.ui.ChatControl;
   import data.DataChatMsg;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import ui.chat.output.ChatMsgItem;
   
   public final class ChatSuosa extends Sprite implements ITween
   {
      
      private var m_msgItem:ChatMsgItem;
      
      private var m_sumTime:int;
      
      private var m_type:int;
      
      public function ChatSuosa()
      {
         super();
         init();
      }
      
      private function init() : void
      {
         addEventListener("click",onMouseClickHandler);
         m_msgItem = new ChatMsgItem();
         m_msgItem.y = 0;
         m_msgItem.x = 0;
         addChild(m_msgItem);
      }
      
      public function addSuosaMsg(param1:DataChatMsg) : void
      {
         if(param1.suonaLevel <= this.m_type || this.m_sumTime > 15000)
         {
            this.m_type = param1.suonaLevel;
            m_sumTime = 0;
            TweenControl.getInstance().addTween(this);
            m_msgItem.updataMsgData(param1);
            return;
         }
      }
      
      private function onMouseClickHandler(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         ChatControl.getInstance().onTextEventSend();
      }
      
      public function refresh(param1:int) : void
      {
         m_sumTime += param1;
         var _loc2_:int = 15000;
         if(this.m_type <= 1)
         {
            _loc2_ = 20000;
         }
         if(m_sumTime > _loc2_)
         {
            clear();
         }
         if(m_msgItem.isRenderFace)
         {
            m_msgItem.refresh(param1);
         }
      }
      
      public function getTextHeight() : Number
      {
         return this.m_msgItem.getTextH();
      }
      
      public function clear() : void
      {
         TweenControl.getInstance().removeTween(this);
         if(parent)
         {
            parent.removeChild(this);
         }
      }
      
      public function destroy() : void
      {
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
   }
}

