package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="30")]
   public class PKKing_RES extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function PKKing_RES()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_PKKing_MainPanel"] = getDefinitionByName("SJ_PKKing_MainPanel") as Class;
      }
   }
}

