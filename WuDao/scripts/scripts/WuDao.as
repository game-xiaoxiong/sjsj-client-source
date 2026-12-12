package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class WuDao extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function WuDao()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["WuDaoPanel"] = getDefinitionByName("WuDaoPanel") as Class;
         this.resourceDic["SJ_WuDaoExchange_Mc"] = getDefinitionByName("SJ_WuDaoExchange_Mc") as Class;
      }
   }
}

