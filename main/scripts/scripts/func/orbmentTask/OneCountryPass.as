package func.orbmentTask
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import utils.ColorTool;
   
   public class OneCountryPass
   {
      
      private static var QUESTION_PNG:int = 4;
      
      private static var ARROW_PNG_ARR:Array = [1,2,3,2];
      
      private var m_content:MovieClip;
      
      private var m_mcBackGround:MovieClip;
      
      private var m_index:int;
      
      private var m_mcPassIcon:MovieClip;
      
      public function OneCountryPass(param1:MovieClip, param2:int)
      {
         super();
         this.m_content = param1;
         this.m_index = param2;
         initName();
      }
      
      private function initName() : void
      {
         m_mcPassIcon = m_content["fla_mcPassIcon"] as MovieClip;
         m_mcPassIcon.stop();
         m_mcBackGround = m_content["fla_mcBackGround"] as MovieClip;
         this.m_content.buttonMode = true;
         this.m_content.addEventListener("click",onClick);
      }
      
      public function refresh() : void
      {
         var _loc2_:Boolean = false;
         var _loc1_:Boolean = OrbmentTaskModule.getInstance().getHasPassByCountryAndIndex(OrbmentTaskModule.getInstance().currentSelectedCountry,this.m_index);
         this.m_content.filters = null;
         if(_loc1_)
         {
            this.m_mcBackGround.gotoAndStop(1);
            this.m_content.mouseEnabled = true;
            this.m_content.mouseChildren = false;
            m_mcPassIcon.gotoAndStop(ARROW_PNG_ARR[this.m_index - 1]);
         }
         else
         {
            _loc2_ = OrbmentTaskModule.getInstance().getHasPassByCountryAndIndex(OrbmentTaskModule.getInstance().currentSelectedCountry,this.m_index - 1);
            if(_loc2_ || this.m_index == 1)
            {
               this.m_mcBackGround.play();
               this.m_content.mouseEnabled = true;
               this.m_content.mouseChildren = false;
               m_mcPassIcon.gotoAndStop(QUESTION_PNG);
            }
            else
            {
               this.m_mcBackGround.gotoAndStop(1);
               this.m_content.filters = ColorTool.FILTER_GREY_COLOR;
               this.m_content.mouseEnabled = false;
               this.m_content.mouseChildren = false;
               m_mcPassIcon.gotoAndStop(QUESTION_PNG);
            }
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         OrbmentTaskModule.getInstance().requestEnterPass(this.m_index);
      }
   }
}

