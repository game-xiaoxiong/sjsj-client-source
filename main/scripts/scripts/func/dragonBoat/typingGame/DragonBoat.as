package func.dragonBoat.typingGame
{
   import flash.display.MovieClip;
   import net.protocol.dragonboat.DragonBoatSend;
   import uiComponent.text.F_label;
   
   public class DragonBoat
   {
      
      private var m_mcBoat:MovieClip;
      
      private var m_iIndex:int;
      
      private var m_txtName:F_label;
      
      private var m_mcDragonBoat:MovieClip;
      
      private var m_count:int = 0;
      
      private var m_finish:Boolean = false;
      
      public function DragonBoat(param1:int, param2:MovieClip)
      {
         super();
         m_iIndex = param1;
         m_mcBoat = param2;
         m_mcBoat["fla_mcBoat"].scaleX = -1;
         initBoat();
      }
      
      private function initBoat() : void
      {
         m_txtName = new F_label(m_mcBoat["fla_mcName"]);
         m_txtName.text = "";
         m_txtName.x = -m_txtName.width;
         m_mcDragonBoat = m_mcBoat["fla_mcBoat"]["fla_mcDragonBoat"];
      }
      
      public function initData() : void
      {
         var _loc1_:Array = DragonBoatController.instance.raceMemberList[m_iIndex];
         if(_loc1_ && _loc1_.length > 0)
         {
            m_txtName.text = _loc1_[1];
            m_mcBoat.x = 530;
         }
         this.m_finish = false;
         m_mcDragonBoat.gotoAndStop(8);
      }
      
      public function boatPlay() : void
      {
         m_mcDragonBoat.gotoAndPlay(m_mcBoat.currentFrame);
      }
      
      public function updatePosition() : void
      {
         var _loc1_:Number = NaN;
         if(this.m_finish)
         {
            m_mcDragonBoat.gotoAndStop(8);
            return;
         }
         _loc1_ = 0;
         if(m_iIndex == DragonBoatController.instance.myRaceIndex - 1)
         {
            _loc1_ = DragonBoatController.instance.getiBoatsDataByIndex(DragonBoatController.instance.myRaceIndex);
            m_mcBoat.x = 530;
            if(_loc1_ >= 3000)
            {
               _loc1_ = 3000;
               this.m_count = 10;
               this.m_finish = true;
               DragonBoatController.instance.isComplete = true;
               DragonBoatController.instance.showFinishMovie();
            }
            if(this.m_count >= 10)
            {
               DragonBoatSend.requestDragonSync(int(_loc1_));
               this.m_count = 0;
            }
            this.m_count++;
            DragonBoatController.instance.raceMemberList[m_iIndex][3] = _loc1_.toString();
            m_txtName.text = DragonBoatController.instance.raceMemberList[m_iIndex][1] + "(" + int(_loc1_) + "m)";
         }
         else
         {
            syncPosition();
         }
      }
      
      public function syncPosition() : void
      {
         var _loc2_:Number = Number(DragonBoatController.instance.raceMemberList[m_iIndex][3]);
         var _loc3_:Number = Number(DragonBoatController.instance.raceMemberList[DragonBoatController.instance.myRaceIndex - 1][3]);
         var _loc4_:Number = _loc2_ - _loc3_;
         var _loc1_:Number = 530 + _loc4_;
         if(_loc1_ < -250 || _loc1_ > 1250)
         {
            m_mcBoat.visible = false;
            m_mcBoat.stop();
         }
         else
         {
            m_mcBoat.visible = true;
            m_mcBoat.x = _loc1_;
            m_mcBoat.play();
         }
         m_txtName.text = DragonBoatController.instance.raceMemberList[m_iIndex][1] + "(" + int(_loc2_) + "m)";
         if(_loc2_ >= 3000)
         {
            this.m_finish = true;
         }
      }
      
      public function showFinish(param1:int) : void
      {
         if(this.m_finish)
         {
            m_mcDragonBoat.gotoAndStop(8);
            m_mcBoat.visible = true;
            m_mcBoat.x = param1;
            m_mcBoat.go;
         }
      }
   }
}

