package
{
   import flash.display.Sprite;
   import flash.system.Security;
   
   [SWF(width="500",height="375",backgroundColor="#ffffff",frameRate="24")]
   [ExcludeClass]
   public class _c18f5ec1b31d7ad18576f33cc397b93f80fa3138131252262b5bcab83c6eee4c_flash_display_Sprite extends Sprite
   {
      
      public function _c18f5ec1b31d7ad18576f33cc397b93f80fa3138131252262b5bcab83c6eee4c_flash_display_Sprite()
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

