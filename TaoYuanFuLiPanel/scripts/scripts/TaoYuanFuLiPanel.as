package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class TaoYuanFuLiPanel extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function TaoYuanFuLiPanel()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_TaoYuanFuLi_Res"] = getDefinitionByName("SJ_TaoYuanFuLi_Res") as Class;
         this.resourceDic["SJ_TaoYuanFuLi_Buy"] = getDefinitionByName("SJ_TaoYuanFuLi_Buy") as Class;
      }
   }
}

