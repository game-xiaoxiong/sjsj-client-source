package func.dragonBoat.typingGame
{
   import flash.display.MovieClip;
   
   public class DragonBoatLittle
   {
      
      private var m_mcView:MovieClip;
      
      private var m_iIndex:int;
      
      private var m_playerHead:MovieClip;
      
      private var m_myHead:MovieClip;
      
      public function DragonBoatLittle(param1:MovieClip, param2:int)
      {
         super();
         m_iIndex = param2;
         m_mcView = param1;
         initView();
      }
      
      private function initView() : void
      {
         m_playerHead = m_mcView["mc_playerHead"];
         m_myHead = m_mcView["mc_myHead"];
         m_myHead.stop();
         m_playerHead.stop();
      }
      
      public function initData() : void
      {
         var _loc1_:Array = DragonBoatController.instance.raceMemberList[m_iIndex];
         if(_loc1_)
         {
            if(m_iIndex == DragonBoatController.instance.myRaceIndex - 1)
            {
               m_myHead.visible = true;
               m_playerHead.visible = false;
               m_myHead.gotoAndStop(int(_loc1_[2]));
            }
            else
            {
               m_myHead.visible = false;
               m_playerHead.visible = true;
               m_playerHead.gotoAndStop(int(_loc1_[2]));
            }
         }
      }
      
      public function updatePosition() : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = 0;
         var _loc1_:Array = DragonBoatController.instance.raceMemberList[m_iIndex];
         if(_loc1_ && _loc1_.length > 0)
         {
            _loc2_ = Number(DragonBoatController.instance.raceMemberList[m_iIndex][3]);
            if(int(_loc2_) > 3000)
            {
               _loc2_ = 3000;
            }
            _loc3_ = _loc2_ * 930 / 3000;
         }
         m_mcView.x = _loc3_;
      }
   }
}

