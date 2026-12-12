package func.ThirteenHours.TimeTravelCorridor
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   
   public class TimeTravelBed extends CommonWindow
   {
      
      private var m_soulVec:Vector.<AvatarItem>;
      
      private var m_btnSure:SimpleButton;
      
      public function TimeTravelBed()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_soulVec = new Vector.<AvatarItem>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_soulVec.push(new AvatarItem(m_mainView["fla_mcItem" + _loc1_],_loc1_,4));
            _loc1_++;
         }
         m_btnSure = m_mainView["fla_btnSure"];
         m_btnSure.addEventListener("click",onSure);
      }
      
      private function onSure(param1:MouseEvent) : void
      {
         TimeTravelCorridorSend.requsetRecoverSoulHP(TimeTravelCorridorControl.getInstance().m_soltId);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "TimeTravelCorridor";
         mainViewClass = "SJ_TimeTravelCorridor_Bed";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_soulVec[_loc1_].update();
            _loc1_++;
         }
      }
      
      public function updateSelectEff() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_soulVec[_loc1_].clearSelectEff();
            _loc1_++;
         }
      }
   }
}

