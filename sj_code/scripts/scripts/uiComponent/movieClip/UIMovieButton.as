package uiComponent.movieClip
{
   import flash.display.SimpleButton;
   import wx.component.Button;
   
   public class UIMovieButton extends Button
   {
      
      public function UIMovieButton(param1:SimpleButton, param2:Array = null)
      {
         super();
         skin = new UIMovieButtonSkin(param1,param2);
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
      }
   }
}

