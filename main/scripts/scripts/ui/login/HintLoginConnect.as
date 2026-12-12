package ui.login
{
   import cfg.Global;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   
   public class HintLoginConnect extends Sprite
   {
      
      public static const LOGIN_CONNECTING:String = "Login_Status_Watting";
      
      private var m_text:MovieClip;
      
      private var m_background:Bitmap;
      
      public function HintLoginConnect()
      {
         super();
      }
      
      public function init() : void
      {
         mouseChildren = false;
         m_text = Global.g_ResourcesManager.getResForDisObj("Login_Status_Watting") as MovieClip;
         graphics.beginFill(0,0.3);
         graphics.drawRect(0,0,1000,560);
         graphics.endFill();
         addChild(m_text);
      }
      
      public function hint(param1:String) : void
      {
         m_text.x = 1000 / 2;
         m_text.y = 560 / 2;
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(m_text)
         {
            if(param1)
            {
               m_text.play();
            }
            else
            {
               m_text.stop();
            }
         }
      }
   }
}

