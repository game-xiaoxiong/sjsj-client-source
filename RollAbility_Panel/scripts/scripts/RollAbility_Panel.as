package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="30")]
   public class RollAbility_Panel extends MovieClip
   {
      
      public var fla_mcIconHolder:MovieClip;
      
      public var resourceDic:Dictionary;
      
      public function RollAbility_Panel()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_SoulForce_RollAbility"] = getDefinitionByName("SJ_SoulForce_RollAbility") as Class;
      }
   }
}

