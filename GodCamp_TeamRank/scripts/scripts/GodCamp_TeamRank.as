package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class GodCamp_TeamRank extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function GodCamp_TeamRank()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["GodCamp_TeamRank_Mc"] = getDefinitionByName("GodCamp_TeamRank_Mc") as Class;
      }
   }
}

