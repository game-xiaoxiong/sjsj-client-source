package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="30")]
   public class SoulForce extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function SoulForce()
      {
         super();
         this.resourceDic["SJ_Soul_SoulForcePanel"] = getDefinitionByName("SJ_Soul_SoulForcePanel") as Class;
         this.resourceDic["SJ_Soul_SoulForceMovie"] = getDefinitionByName("SJ_Soul_SoulForceMovie") as Class;
      }
   }
}

