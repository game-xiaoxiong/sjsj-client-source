package ui.story
{
   import animation.ITween;
   import control.TweenControl;
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.filters.ColorMatrixFilter;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import ui.base.UIFactory;
   import utils.ColorMatrix;
   import utils.ColorTool;
   
   public class StoryKeyButton extends Sprite implements ITween
   {
      
      private const DELTA:Number = 0.0013;
      
      private const MAX:Number = 0.4;
      
      private const MIN:Number = -0.2;
      
      private var m_bitmap:Bitmap;
      
      private var m_keyText:TextField;
      
      private var m_matrix:ColorMatrix;
      
      private var m_Increase:Boolean;
      
      private var m_alpha:Number = 1;
      
      public function StoryKeyButton(param1:String)
      {
         super();
         init(param1);
         this.mouseChildren = false;
         this.mouseEnabled = false;
      }
      
      private function init(param1:String) : void
      {
         this.m_bitmap = UIFactory.getBitmap("NSJ_Key_Button");
         if(this.m_bitmap)
         {
            addChild(this.m_bitmap);
         }
         var _loc2_:TextFormat = new TextFormat("黑体",15,0,false);
         _loc2_.align = "center";
         this.m_keyText = new TextField();
         this.m_keyText.type = "dynamic";
         this.m_keyText.textColor = 15856113;
         this.m_keyText.width = 30;
         this.m_keyText.height = 30;
         this.m_keyText.defaultTextFormat = _loc2_;
         this.m_keyText.text = param1;
         addChild(this.m_keyText);
      }
      
      public function set blink(param1:Boolean) : void
      {
         if(param1)
         {
            TweenControl.getInstance().addTween(this);
         }
         else
         {
            TweenControl.getInstance().removeTween(this);
            m_bitmap.filters = [];
         }
      }
      
      public function refresh(param1:int) : void
      {
         if(m_Increase)
         {
            m_alpha += 0.0013 * param1;
            if(m_alpha > 0.4)
            {
               m_alpha = 0.4;
               m_Increase = false;
            }
         }
         else
         {
            m_alpha -= 0.0013 * param1;
            if(m_alpha < -0.2)
            {
               m_alpha = -0.2;
               m_Increase = true;
            }
         }
         m_matrix = new ColorMatrix(ColorTool.FILTER_RED_COLOR);
         m_matrix.adjustColor(255 * m_alpha,0,0,0);
         m_bitmap.filters = [new ColorMatrixFilter(m_matrix)];
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
         if(m_bitmap)
         {
            this.removeChild(m_bitmap);
            m_bitmap = null;
         }
         if(m_keyText)
         {
            this.removeChild(m_keyText);
            m_keyText = null;
         }
      }
   }
}

