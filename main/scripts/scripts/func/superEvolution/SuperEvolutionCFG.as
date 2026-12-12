package func.superEvolution
{
   import cfg.Global;
   
   public class SuperEvolutionCFG
   {
      
      private static var m_evolutionArr:Array;
      
      public var soulID:int;
      
      public var swfName:String;
      
      public var hintResource:String;
      
      public var typeArr:Array;
      
      public var type:int;
      
      public var passResource:String;
      
      public var selectResource:String;
      
      public var skillResource:Array;
      
      public function SuperEvolutionCFG(param1:int)
      {
         super();
         soulID = param1;
         switch(param1)
         {
            case 10014:
               type = 1;
               typeArr = [1,2];
               break;
            case 10182:
               type = 2;
               typeArr = [3,4];
               break;
            case 10405:
               type = 3;
               typeArr = [5,6];
         }
         swfName = "SuperEvolution";
         passResource = "SuperEvolution_Pass_Panel";
         selectResource = "SuperEvolution_Select_Panel";
         skillResource = ["SuperEvolution_Skill1_Panel","SuperEvolution_Skill2_Panel"];
         hintResource = "SuperEvolution_Hint_Panel";
      }
      
      private static function initXml() : void
      {
         var _loc1_:OneEvolution = null;
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propEvolSoul");
         m_evolutionArr = [];
         for(var _loc3_:String in _loc2_)
         {
            if(!(_loc2_[_loc3_] is String))
            {
               _loc1_ = new OneEvolution(_loc2_[_loc3_]);
               m_evolutionArr[_loc1_.id] = _loc1_;
            }
         }
      }
      
      private static function getEvolutionById(param1:int) : OneEvolution
      {
         if(!m_evolutionArr)
         {
            initXml();
         }
         return m_evolutionArr[param1];
      }
      
      public function getEvolutionByIndex(param1:int) : OneEvolution
      {
         return getEvolutionById(typeArr[param1 - 1]);
      }
   }
}

