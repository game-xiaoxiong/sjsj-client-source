package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class MoveToStopUI extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function MoveToStopUI()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_MoveToStop_MianViewUI"] = getDefinitionByName("SJ_MoveToStop_MianViewUI") as Class;
         this.resourceDic["SJ_MoveToStop_TipUI"] = getDefinitionByName("SJ_MoveToStop_TipUI") as Class;
         this.resourceDic["SJ_MoveToStopPass_MainUI"] = getDefinitionByName("SJ_MoveToStopPass_MainUI") as Class;
         this.resourceDic["SJ_MoveToStop_Evaluate_MainUI"] = getDefinitionByName("SJ_MoveToStop_Evaluate_MainUI") as Class;
      }
   }
}

