package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="30")]
   public class AlivePanel extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function AlivePanel()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["fla_alivePanel"] = getDefinitionByName("fla_alivePanel") as Class;
         this.resourceDic["fla_number"] = getDefinitionByName("fla_number") as Class;
         this.resourceDic["fla_arena_number"] = getDefinitionByName("fla_arena_number") as Class;
         this.resourceDic["fla_arena_number_pk"] = getDefinitionByName("fla_arena_number_pk") as Class;
      }
   }
}

