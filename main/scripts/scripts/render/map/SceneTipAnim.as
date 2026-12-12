package render.map
{
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import ui.base.UIFactory;
   
   public class SceneTipAnim extends Sprite
   {
      
      private var m_nameBox:TextField;
      
      private var m_infoBox:TextField;
      
      private var m_name:String = "";
      
      private var m_info:String = "";
      
      private var m_currTime:int = 0;
      
      private var m_maxTime:int = 4000;
      
      private var m_bgImg:Bitmap;
      
      public function SceneTipAnim()
      {
         super();
         m_bgImg = UIFactory.getBitmap("SJ_MapName_Bg");
         addChild(m_bgImg);
         m_nameBox = new TextField();
         m_nameBox.defaultTextFormat = new TextFormat(null,30,13434624,false);
         m_nameBox.filters = [new GlowFilter(13434624,1,2,2,3),new GlowFilter(0,1,5,5,3)];
         m_nameBox.autoSize = "left";
         addChild(m_nameBox);
         m_infoBox = new TextField();
         m_infoBox.defaultTextFormat = new TextFormat(null,24,16776960,false);
         m_infoBox.filters = [new GlowFilter(13434624,1,2,2,2),new GlowFilter(0,1,5,5,3)];
         m_infoBox.autoSize = "center";
         addChild(m_infoBox);
         tabEnabled = false;
         mouseEnabled = false;
         mouseChildren = false;
      }
      
      public function reinit(param1:String, param2:String) : void
      {
         m_currTime = 0;
         if(param1 == m_nameBox.text && param2 == m_infoBox.text)
         {
            return;
         }
         m_nameBox.text = param1;
         m_infoBox.text = param2;
         m_bgImg.x = -(int(m_bgImg.width / 2));
         m_infoBox.x = -(int(m_infoBox.width / 2));
         m_infoBox.y = 9;
         m_nameBox.x = -(int(m_nameBox.width / 2));
         m_nameBox.y = 45;
      }
      
      public function render(param1:int) : void
      {
         m_currTime += param1;
         if(m_currTime < 1000)
         {
            alpha = m_currTime / 1000;
         }
         else if(m_currTime > m_maxTime - 1000)
         {
            alpha = 1 - (m_currTime - (m_maxTime - 1000)) / 1000;
         }
         visible = alpha > 0.1;
      }
      
      public function get complete() : Boolean
      {
         return this.m_currTime >= this.m_maxTime;
      }
      
      public function clean() : void
      {
         m_nameBox.text = "";
         m_infoBox.text = "";
         m_currTime = 4000;
         alpha = 0;
      }
   }
}

