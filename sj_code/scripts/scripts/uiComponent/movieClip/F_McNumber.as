package uiComponent.movieClip
{
   import flash.display.MovieClip;
   import utils.SWFUtils;
   
   public class F_McNumber extends F_number
   {
      
      public function F_McNumber(param1:MovieClip, param2:Array, param3:int = 1)
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(Boolean(param1["fla_mcNum0"]))
         {
            if(Boolean(param1["fla_mcNum1"]))
            {
               _loc4_ = Math.abs((param1["fla_mcNum0"] as MovieClip).x - (param1["fla_mcNum1"] as MovieClip).x);
               _loc5_ = (param1["fla_mcNum0"] as MovieClip).height;
            }
            else
            {
               _loc4_ = (param1["fla_mcNum0"] as MovieClip).width;
               _loc5_ = (param1["fla_mcNum0"] as MovieClip).height;
            }
         }
         super(param2,_loc4_,_loc5_,param3);
         SWFUtils.replaceDisplayObject(param1,this);
      }
   }
}

