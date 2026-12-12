package debuge.newstoryediter
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import uiComponent.button.F_button;
   
   public class NewStoryStepsView
   {
      
      private var m_mcView:MovieClip;
      
      private var m_vecSteps:Vector.<NewStoryStep>;
      
      private var m_iMaxStep:int;
      
      private var m_iCurPage:int;
      
      private var m_btnRigth:F_button;
      
      private var m_btnLeft:F_button;
      
      private var m_arrActionIds:Array;
      
      public function NewStoryStepsView(param1:MovieClip)
      {
         super();
         m_mcView = param1;
         initSteps();
      }
      
      private function initSteps() : void
      {
         var _loc1_:int = 0;
         m_vecSteps = new Vector.<NewStoryStep>();
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            m_vecSteps.push(new NewStoryStep(m_mcView["fla_mcStroyStep" + _loc1_]));
            _loc1_++;
         }
         m_btnRigth = new F_button(m_mcView["fla_btnNextPage"]);
         m_btnLeft = new F_button(m_mcView["fla_btnPrepage"]);
         m_btnRigth.addEventListener("click",onNext);
         m_btnLeft.addEventListener("click",onPre);
      }
      
      private function onPre(param1:MouseEvent) : void
      {
         m_iCurPage = m_iCurPage - 1;
         if(m_iCurPage < 0)
         {
            m_iCurPage = 0;
         }
         updateItem();
      }
      
      private function onNext(param1:MouseEvent) : void
      {
         m_iCurPage = m_iCurPage + 1;
         var _loc2_:int = Math.ceil(m_iMaxStep / 7);
         if(m_iCurPage > _loc2_)
         {
            m_iCurPage = _loc2_;
         }
         updateItem();
      }
      
      public function updateStep(param1:int) : void
      {
         m_iMaxStep = param1;
         m_iCurPage = 0;
         updateItem();
      }
      
      private function updateItem() : void
      {
         var _loc1_:int = m_iCurPage * 7;
         for each(var _loc2_:NewStoryStep in m_vecSteps)
         {
            if(++_loc1_ <= m_iMaxStep)
            {
               if(m_arrActionIds == null)
               {
                  _loc2_.setNum(_loc1_);
               }
               else
               {
                  _loc2_.setNum(m_arrActionIds[_loc1_ - 1],true);
               }
            }
            else
            {
               _loc2_.setNum(-1);
            }
         }
      }
      
      public function setactionids(param1:Array) : void
      {
         m_arrActionIds = param1;
      }
   }
}

