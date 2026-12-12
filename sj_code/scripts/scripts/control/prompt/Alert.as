package control.prompt
{
   import flash.display.Sprite;
   import ui.PopUpControl;
   import ui.skin.AlertSkin;
   import wx.component.AlertPanel;
   import wx.events.CloseEvent;
   
   public class Alert
   {
      
      public static const YES:uint = 1;
      
      public static const NO:uint = 2;
      
      public static const OK:uint = 4;
      
      public static const CANCEL:uint = 8;
      
      public static const NONMODAL:uint = 32768;
      
      public function Alert()
      {
         super();
      }
      
      public static function show(param1:String, param2:String, param3:uint = 4, param4:Sprite = null, param5:Function = null, param6:uint = 4) : AlertPanel
      {
         var _loc7_:AlertPanel = null;
         if(Boolean(param3 & Alert.OK) || Boolean(param3 & Alert.CANCEL) || Boolean(param3 & Alert.YES) || Boolean(param3 & Alert.NO))
         {
            _loc7_ = new AlertPanel(param3);
            _loc7_.showCloseButton = false;
         }
         _loc7_.skin = AlertSkin;
         _loc7_.title = param1;
         _loc7_.message = param2;
         if(param5 != null)
         {
            _loc7_.addEventListener(CloseEvent.CLOSE,param5);
         }
         PopUpControl.addPopUp(_loc7_,param4);
         PopUpControl.centerPopUp(_loc7_);
         return _loc7_;
      }
   }
}

