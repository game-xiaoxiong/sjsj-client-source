package render.role
{
   import cfg.GlobalResource;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.text.TextField;
   
   public class PKTalk extends Sprite
   {
      
      private var m_type:int = 0;
      
      private var m_frame1:DisplayObject;
      
      private var m_frame2:DisplayObject;
      
      private var m_text:TextField;
      
      public function PKTalk()
      {
         super();
         init();
         parseBackGround();
         mouseChildren = false;
         mouseEnabled = false;
         tabEnabled = false;
      }
      
      private function init() : void
      {
         m_frame1 = GlobalResource.getDisplayObject(GlobalResource.PK_TALK_LEFT);
         m_frame2 = GlobalResource.getDisplayObject(GlobalResource.PK_TALK_RIGHT);
         m_frame1.x = -23;
         m_frame1.y = -10;
         m_frame2.x = -10;
         m_frame2.y = -10;
         addChild(this.m_frame1);
         addChild(this.m_frame2);
         this.m_text = new TextField();
         this.m_text.x = 0;
         this.m_text.y = 0;
         this.m_text.width = 120;
         this.m_text.wordWrap = true;
         this.m_text.multiline = true;
         this.m_text.mouseEnabled = false;
         this.m_text.textColor = 16777215;
         this.m_text.autoSize = "left";
         addChild(this.m_text);
      }
      
      private function parseBackGround() : void
      {
         if(m_type == 0)
         {
            m_frame1.visible = true;
            m_frame2.visible = false;
         }
         else
         {
            m_frame1.visible = false;
            m_frame2.visible = true;
         }
      }
      
      public function set type(param1:int) : void
      {
         m_type = param1;
         parseBackGround();
      }
      
      public function set htmlText(param1:String) : void
      {
         m_text.htmlText = param1;
         resetFrame();
      }
      
      public function set text(param1:String) : void
      {
         m_text.text = param1;
         resetFrame();
      }
      
      private function resetFrame() : void
      {
         if(m_type == 0)
         {
            m_frame1.width = m_text.textWidth + 35;
            m_frame1.height = m_text.textHeight + 35;
            x = 100;
            y = -150;
         }
         else
         {
            m_frame2.width = m_text.textWidth + 35;
            m_frame2.height = m_text.textHeight + 35;
            x = -90 - m_text.textWidth;
            y = -150;
         }
      }
   }
}

