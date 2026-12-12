package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="30")]
   public class PassTitlePanel extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function PassTitlePanel()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_PassTitlePanel"] = getDefinitionByName("SJ_PassTitlePanel") as Class;
      }
   }
}

