package ui.story
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.text.TextField;
   
   public class StoryEndText extends Sprite
   {
      
      private var m_endText:TextField;
      
      private var m_mouse:MovieClip;
      
      public function StoryEndText(param1:String)
      {
         super();
         init(param1);
         this.mouseChildren = false;
      }
      
      private function init(param1:String) : void
      {
         m_endText = new TextField();
         m_endText.htmlText = "<font color=\'#ffff00\' size=\'14\'><u>" + param1 + "</u></font>";
         this.m_endText.width = this.m_endText.textWidth + 4;
         this.m_endText.height = this.m_endText.textHeight + 4;
         m_mouse = Global.g_ResourcesManager.getResForDisObj("SJ_New_Guide_Mouse") as MovieClip;
         if(m_mouse)
         {
            this.addChild(m_mouse);
            this.m_endText.x = 30;
            this.m_endText.y = 10;
         }
         this.addChild(m_endText);
      }
   }
}

