package uiComponent.movieClip
{
   import flash.display.DisplayObject;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import wx.core.EdgeMetrics;
   
   public class UIMovieSkin extends Sprite
   {
      
      private var m_kButton:SimpleButton;
      
      private var m_arrFrames:Array;
      
      private var m_upState:DisplayObject;
      
      private var m_overState:DisplayObject;
      
      private var m_downState:DisplayObject;
      
      private var m_disabledState:DisplayObject;
      
      private var m_selectedUpState:DisplayObject;
      
      private var m_selectedOverState:DisplayObject;
      
      private var m_selectedDownState:DisplayObject;
      
      private var m_selectedDisabledState:EdgeMetrics;
      
      public function UIMovieSkin(param1:SimpleButton, param2:Array = null)
      {
         super();
         graphics.clear();
         graphics.beginFill(0,1);
         graphics.drawRect(0,0,500,500);
         graphics.endFill();
      }
   }
}

