package ui.commonComponent
{
   import flash.display.DisplayObject;
   import utils.ImageProcessUtil;
   
   public class CommonFilterPack
   {
      
      private var m_content:DisplayObject;
      
      private var m_brightness:Number = 0;
      
      public function CommonFilterPack(param1:DisplayObject)
      {
         super();
         m_content = param1;
      }
      
      public function get brightness() : Number
      {
         return m_brightness;
      }
      
      public function set brightness(param1:Number) : void
      {
         m_brightness = param1;
         ImageProcessUtil.getInstance().brightness(m_content,param1);
      }
   }
}

