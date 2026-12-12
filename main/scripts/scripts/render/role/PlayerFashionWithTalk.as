package render.role
{
   import control.ObjectManager;
   import data.DataChatMsg;
   import data.PlayerData;
   
   public class PlayerFashionWithTalk extends PlayerFashion
   {
      
      private var m_talkFrame:PlayerTalk;
      
      private var m_talkFrameY:int;
      
      public function PlayerFashionWithTalk()
      {
         super();
      }
      
      override public function reset(param1:PlayerData) : void
      {
         if(m_data != param1)
         {
            if(this.m_talkFrame)
            {
               this.removeChild(this.m_talkFrame);
               this.m_talkFrame.destroy();
               this.m_talkFrame = null;
               return;
            }
         }
         super.reset(param1);
      }
      
      override public function refresh(param1:int) : void
      {
         super.refresh(param1);
         this.renderTalk(param1);
      }
      
      public function addTalk(param1:DataChatMsg, param2:int = -220) : void
      {
         if(!this.m_talkFrame)
         {
            this.m_talkFrame = ObjectManager.getInstance().getTalkFrame();
            this.addChild(this.m_talkFrame);
         }
         this.m_talkFrame.updataMsgItem(param1);
         m_talkFrameY = param2;
         this.m_talkFrame.y = m_talkFrameY;
      }
      
      protected function renderTalk(param1:int) : void
      {
         if(!this.m_talkFrame)
         {
            return;
         }
         if(this.m_talkFrame.isCompleted())
         {
            this.removeChild(this.m_talkFrame);
            this.m_talkFrame.destroy();
            this.m_talkFrame = null;
            return;
         }
         this.m_talkFrame.refresh(param1);
         this.m_talkFrame.y = m_talkFrameY;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         if(this.m_talkFrame)
         {
            this.removeChild(this.m_talkFrame);
            this.m_talkFrame.destroy();
            this.m_talkFrame = null;
         }
      }
   }
}

