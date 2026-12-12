package func.dragonVally.ui.dragonCamp
{
   import flash.display.MovieClip;
   import uiComponent.window.WindowPage;
   
   public class TabPageTrainGame extends WindowPage
   {
      
      private var m_trainItemVec:Vector.<TrainItemUI> = new Vector.<TrainItemUI>();
      
      public function TabPageTrainGame(param1:MovieClip, param2:int)
      {
         super(param1,param2);
      }
      
      override protected function initName() : void
      {
         var _loc1_:int = 0;
         super.initName();
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            m_trainItemVec.push(new TrainItemUI(m_content["fla_mcTrianItem" + _loc1_],_loc1_));
            _loc1_++;
         }
      }
      
      override public function addInit() : void
      {
         var _loc1_:int = 0;
         super.addInit();
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            m_trainItemVec[_loc1_ - 1].update();
            _loc1_++;
         }
      }
      
      override public function removeInit() : void
      {
         super.removeInit();
      }
      
      override public function refresh(param1:int) : void
      {
         var _loc2_:int = 0;
         super.refresh(param1);
         _loc2_ = 1;
         while(_loc2_ <= 4)
         {
            m_trainItemVec[_loc2_ - 1].update();
            _loc2_++;
         }
      }
   }
}

