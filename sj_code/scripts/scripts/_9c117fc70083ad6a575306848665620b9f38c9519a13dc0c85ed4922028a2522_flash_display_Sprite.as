package
{
   import flash.display.Sprite;
   import flash.system.Security;
   
   [SWF(width="500",height="375",backgroundColor="#ffffff",frameRate="24")]
   [ExcludeClass]
   public class _9c117fc70083ad6a575306848665620b9f38c9519a13dc0c85ed4922028a2522_flash_display_Sprite extends Sprite
   {
      
      public function _9c117fc70083ad6a575306848665620b9f38c9519a13dc0c85ed4922028a2522_flash_display_Sprite()
      {
         super();
      }
      
      public function allowDomainInRSL(... rest) : void
      {
         Security.allowDomain(rest);
      }
      
      public function allowInsecureDomainInRSL(... rest) : void
      {
         Security.allowInsecureDomain(rest);
      }
   }
}

