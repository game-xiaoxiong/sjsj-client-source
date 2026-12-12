package func.orbment
{
   import control.load.ResetBitmap;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   import utils.SWFUtils;
   
   public class OrbmentAttrItem
   {
      
      private var m_content:MovieClip;
      
      private var m_textAttrCount:F_label;
      
      private var m_mcAttrIcon:MovieClip;
      
      private var m_icon:ResetBitmap;
      
      private var m_origionX:Number;
      
      private var m_origionY:Number;
      
      public function OrbmentAttrItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         this.initName();
      }
      
      private function initName() : void
      {
         m_content.mouseEnabled = false;
         m_content.mouseChildren = false;
         m_origionX = m_content.x;
         m_origionY = m_content.y;
         m_textAttrCount = new F_label(m_content["fla_textAttrCount"] as TextField);
         m_icon = new ResetBitmap();
         SWFUtils.replaceDisplayObject(m_content["fla_mcAttrIcon"] as MovieClip,m_icon);
      }
      
      public function setData(param1:int, param2:int, param3:Number = 0, param4:Number = 0) : void
      {
         m_icon.getBitmapDataByStr(OrbmentModule.ATTR_NAME[param1 - 1]);
         this.m_textAttrCount.text = "X" + param2;
         this.m_content.x = this.m_origionX + param3;
         this.m_content.y = this.m_origionY + param4;
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
   }
}

