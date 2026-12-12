package func.solaTermGiftBag
{
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.newGuide.NewGuideControl;
   import ui.topButton.TopButtonControl;
   
   public class SolaTermGiftBagCallback
   {
      
      public function SolaTermGiftBagCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8835,onSolaRermGiftBagStatus);
      }
      
      public static function onSolaRermGiftBagStatus(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         SolaTermGiftBagControl.getInstance().getDataById(_loc3_);
         if(_loc2_ == 0 && !NewGuideControl.getInstance().isInGuide())
         {
            SolaTermGiftBagControl.getInstance().openPanel();
         }
         TopButtonControl.getInstance().addDynamicBtn(73);
      }
   }
}

