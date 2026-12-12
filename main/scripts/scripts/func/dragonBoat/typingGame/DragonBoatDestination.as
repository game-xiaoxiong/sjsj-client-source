package func.dragonBoat.typingGame
{
   import flash.display.MovieClip;
   
   public class DragonBoatDestination
   {
      
      private var m_mcView:MovieClip;
      
      public function DragonBoatDestination(param1:MovieClip)
      {
         super();
         m_mcView = param1;
         initView();
      }
      
      private function initView() : void
      {
      }
      
      public function updatePosition() : void
      {
         var _loc3_:Number = 3000;
         var _loc2_:Number = Number(DragonBoatController.instance.raceMemberList[DragonBoatController.instance.myRaceIndex - 1][3]);
         var _loc4_:Number = _loc2_ - _loc3_;
         var _loc1_:Number = 530 - _loc4_;
         if(_loc1_ < -250 || _loc1_ > 1250)
         {
            m_mcView.visible = false;
            m_mcView.stop();
         }
         else
         {
            m_mcView.visible = true;
            m_mcView.play();
            m_mcView.x = _loc1_ - 20;
            DragonBoatController.instance.showFinishBoat(_loc1_);
         }
      }
   }
}

