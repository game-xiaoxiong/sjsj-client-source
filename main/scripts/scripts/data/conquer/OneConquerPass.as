package data.conquer
{
   public class OneConquerPass
   {
      
      public var num:int;
      
      public var bossId:int;
      
      public var words:String;
      
      public var sceneId:int;
      
      public var bossImage:String;
      
      public var bossBodyImage:String;
      
      public var bossName:String;
      
      public var passID:int;
      
      public var soulID:int;
      
      public var monX:int;
      
      public var monY:int;
      
      public function OneConquerPass(param1:int)
      {
         super();
         this.num = param1;
      }
      
      public function readXML(param1:XML) : void
      {
         this.bossId = int(param1.attribute("index"));
         this.sceneId = int(param1.attribute("SceneID"));
         this.words = String(param1.attribute("Talk"));
         this.bossImage = String(param1.attribute("SoulSmallHeadImage"));
         this.bossBodyImage = String(param1.attribute("SoulBodyImage"));
         this.bossName = String(param1.attribute("Name"));
         this.passID = int(param1.attribute("PassID"));
         this.soulID = int(param1.attribute("SoulID"));
         this.monX = int(param1.attribute("MonX"));
         this.monY = int(param1.attribute("MonY"));
      }
   }
}

